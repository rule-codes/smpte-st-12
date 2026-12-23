#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Rate
    import SMPTE_ST_12
    import Testing

    extension Allocations {
        static func ntsc() throws(Rate.Error) -> Rate { try Rate(30000, per: 1001) }
        // SAFETY: made once and never mutated; the suite runs serialized.
        nonisolated(unsafe) static let frame: Cardinal = Cardinal(107_892 as UInt)
        static func timecode() throws(SMPTE.ST.`12`.`1`.Timecode.Error) -> SMPTE.ST.`12`.`1`.Timecode {
            try SMPTE.ST.`12`.`1`.Timecode(frame: Cardinal(107_892 as UInt), nominal: .thirty, counting: .drop)
        }

        @Test
        func `SMPTE.ST.12.1.Timecode.init(frame:at:) makes no allocation`() throws(Rate.Error) {
            let ntsc = try Self.ntsc()
            Self.record("SMPTE.ST.12.1.Timecode.init(frame:at:)", expected: 0) {
                do throws(SMPTE.ST.`12`.`1`.Timecode.Error) {
                    Benchmark.consume(try SMPTE.ST.`12`.`1`.Timecode(frame: Self.frame, at: ntsc))
                } catch {}
            }
        }

        @Test
        func `SMPTE.ST.12.1.Timecode.Nominal.counting(_:) makes no allocation`() throws(Rate.Error) {
            let ntsc = try Self.ntsc()
            Self.record("SMPTE.ST.12.1.Timecode.Nominal.counting(_:)", expected: 0) {
                Benchmark.consume(SMPTE.ST.`12`.`1`.Timecode.Nominal.counting(ntsc))
            }
        }

        @Test
        func `SMPTE.ST.12.1.Timecode.frame makes no allocation`() throws(SMPTE.ST.`12`.`1`.Timecode.Error) {
            let timecode = try Self.timecode()
            Self.record("SMPTE.ST.12.1.Timecode.frame", expected: 0) {
                Benchmark.consume(timecode.frame)
            }
        }

        @Test
        func `SMPTE.ST.12.1.Timecode.description makes one allocation`() throws(SMPTE.ST.`12`.`1`.Timecode.Error) {
            let timecode = try Self.timecode()
            Self.record("SMPTE.ST.12.1.Timecode.description", expected: 1) {
                Benchmark.consume(timecode.description)
            }
        }
    }
#endif
