public import Rate

extension SMPTE.ST.`12`.`1`.Timecode {
    @frozen public enum Error: Swift.Error, Hashable {
        case drop(Nominal)
        case uncounted(Rate)
    }
}
