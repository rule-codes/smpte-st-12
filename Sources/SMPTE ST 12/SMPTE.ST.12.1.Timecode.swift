public import Cardinal
public import Rate

extension SMPTE.ST.`12`.`1` {
    @frozen public struct Timecode: Hashable {
        public let hours: Int
        public let minutes: Int
        public let seconds: Int
        public let frames: Int
        public let nominal: Nominal
        public let counting: Counting
    }
}

extension SMPTE.ST.`12`.`1`.Timecode {
    public init(frame count: Cardinal, nominal: Nominal, counting: Counting) throws(SMPTE.ST.`12`.`1`.Timecode.Error) {
        let perSecond = nominal.frames
        let skipped = counting == .drop ? perSecond / 15 : 0
        guard counting == .nonDrop || perSecond % 30 == 0 else { throw .drop(nominal) }
        let count = Int(clamping: count)
        var label = count
        if counting == .drop {
            let minute = perSecond * 60 - skipped
            let tens = count / (minute * 10 + skipped)
            let rest = count % (minute * 10 + skipped)
            label += 9 * skipped * tens + (rest > skipped ? skipped * ((rest - skipped) / minute) : 0)
        }
        self.init(
            hours: label / (perSecond * 3600) % 24,
            minutes: label / (perSecond * 60) % 60,
            seconds: label / perSecond % 60,
            frames: label % perSecond,
            nominal: nominal,
            counting: counting
        )
    }

    public var frame: Cardinal {
        let perSecond = nominal.frames
        let minutes = 60 * hours + self.minutes
        let label = ((minutes * 60) + seconds) * perSecond + frames
        let count = counting == .drop ? label - perSecond / 15 * (minutes - minutes / 10) : label
        return Cardinal(UInt(count))
    }
}

extension SMPTE.ST.`12`.`1`.Timecode {
    public init(frame count: Cardinal, at rate: Rate) throws(SMPTE.ST.`12`.`1`.Timecode.Error) {
        guard let (nominal, counting) = Nominal.counting(rate) else { throw .uncounted(rate) }
        try self.init(frame: count, nominal: nominal, counting: counting)
    }
}

extension SMPTE.ST.`12`.`1`.Timecode: CustomStringConvertible {
    public var description: String {
        func two(_ value: Int) -> String { value < 10 ? "0\(value)" : "\(value)" }
        return "\(two(hours)):\(two(minutes)):\(two(seconds))\(counting == .drop ? ";" : ":")\(two(frames))"
    }
}
