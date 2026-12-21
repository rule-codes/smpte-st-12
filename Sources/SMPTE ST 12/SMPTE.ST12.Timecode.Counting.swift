extension SMPTE.ST12.Timecode {
    @frozen public enum Counting: Sendable, Hashable {
        case nonDrop
        case drop
    }
}
