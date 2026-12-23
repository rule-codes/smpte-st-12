public import Rate

extension SMPTE.ST.`12`.`1`.Timecode {
    @frozen public enum Nominal: Hashable, CaseIterable {
        case twentyFour
        case twentyFive
        case thirty
        case fortyEight
        case fifty
        case sixty
    }
}

extension SMPTE.ST.`12`.`1`.Timecode.Nominal {
    public var frames: Int {
        switch self {
        case .twentyFour: 24
        case .twentyFive: 25
        case .thirty: 30
        case .fortyEight: 48
        case .fifty: 50
        case .sixty: 60
        }
    }
}

extension SMPTE.ST.`12`.`1`.Timecode.Nominal {
    public static func counting(_ rate: Rate) -> (nominal: Self, counting: SMPTE.ST.`12`.`1`.Timecode.Counting)? {
        guard
            let numerator = rate.frequency.numerator.exactly(Int.self),
            let denominator = rate.frequency.denominator.exactly(Int.self)
        else { return nil }
        let (slowed, overflow) = numerator.multipliedReportingOverflow(by: 1001)
        for candidate in Self.allCases {
            if denominator == 1, numerator == candidate.frames { return (candidate, .nonDrop) }
            let (whole, wide) = denominator.multipliedReportingOverflow(by: candidate.frames * 1000)
            if !overflow, !wide, slowed == whole {
                return (candidate, candidate.frames % 30 == 0 ? .drop : .nonDrop)
            }
        }
        return nil
    }
}
