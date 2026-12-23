import SMPTE_ST_12
import Testing

@Suite struct `Old Path Tests` {
    @Test func `the path without the part names the same types`() {
        #expect(SMPTE.ST12.self == SMPTE.ST.`12`.self)
        #expect(SMPTE.ST12.Timecode.self == SMPTE.ST.`12`.`1`.Timecode.self)
        #expect(SMPTE.ST12.Timecode.Nominal.self == SMPTE.ST.`12`.`1`.Timecode.Nominal.self)
    }
}
