public import Rate

extension SMPTE_ST_12.Timecode {
    @frozen public enum Error: Swift.Error, Sendable, Hashable {
        case drop(Nominal)
        case uncounted(Rate)
    }
}
