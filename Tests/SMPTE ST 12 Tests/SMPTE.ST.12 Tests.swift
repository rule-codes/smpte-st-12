import SMPTE_ST_12
import Testing

@Suite
struct `SMPTE.ST.12 Tests` {
    @Test
    func `the family's namespace is named by its number`() {
        #expect("\(SMPTE.ST.`12`.self)" == "`12`")
    }
}
