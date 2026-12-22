extension SMPTE.ST12.Timecode {
    @frozen public enum Counting: Hashable {
        case nonDrop
        case drop
    }
}
