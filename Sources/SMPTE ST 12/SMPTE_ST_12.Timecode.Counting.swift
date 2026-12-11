extension SMPTE_ST_12.Timecode {
    @frozen public enum Counting: Sendable, Hashable {
        case nonDrop
        case drop
    }
}
