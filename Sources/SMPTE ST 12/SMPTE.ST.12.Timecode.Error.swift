public import Rate

extension SMPTE.ST.`12`.Timecode {
    @frozen public enum Error: Swift.Error, Sendable, Hashable {
        case drop(Nominal)
        case uncounted(Rate)
    }
}
