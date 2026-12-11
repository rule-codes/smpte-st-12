public import Rate

extension SMPTE_ST_12.Timecode {
    @frozen public enum Nominal: Sendable, Hashable, CaseIterable {
        case twentyFour
        case twentyFive
        case thirty
        case fortyEight
        case fifty
        case sixty
    }
}

extension SMPTE_ST_12.Timecode.Nominal {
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

extension SMPTE_ST_12.Timecode.Nominal {
    public static func counting(_ rate: Rate) -> (nominal: Self, counting: SMPTE_ST_12.Timecode.Counting)? {
        for candidate in Self.allCases {
            if rate.frequency == Rational(candidate.frames) { return (candidate, .nonDrop) }
            if rate.frequency * Rational(1001) == Rational(candidate.frames * 1000) {
                return (candidate, candidate.frames % 30 == 0 ? .drop : .nonDrop)
            }
        }
        return nil
    }
}
