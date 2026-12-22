public import Rate

extension SMPTE.ST12.Timecode {
    @frozen public enum Error: Swift.Error, Hashable {
        case drop(Nominal)
        case uncounted(Rate)
    }
}
