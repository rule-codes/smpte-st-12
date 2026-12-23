extension SMPTE.ST.`12`.`1`.Timecode {
    @frozen public enum Counting: Hashable {
        case nonDrop
        case drop
    }
}
