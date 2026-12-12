#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Rate
    import SMPTE_ST_12
    import Testing

    extension Allocations {
        // SAFETY: made once and never mutated; the suite runs serialized.
        nonisolated(unsafe) static let ntsc: Rate = try! Rate(30000, per: 1001)
        // SAFETY: made once and never mutated; the suite runs serialized.
        nonisolated(unsafe) static let frame: Cardinal = Cardinal(107_892 as UInt)
        // SAFETY: made once and never mutated; the suite runs serialized.
        nonisolated(unsafe) static let timecode: SMPTE_ST_12.Timecode = try! SMPTE_ST_12.Timecode(
            frame: Cardinal(107_892 as UInt),
            nominal: .thirty,
            counting: .drop
        )

        @Test
        func `SMPTE_ST_12.Timecode.init(frame:at:) makes no allocation`() {
            Self.record("SMPTE_ST_12.Timecode.init(frame:at:)", expected: 0) {
                Benchmark.consume(try? SMPTE_ST_12.Timecode(frame: Self.frame, at: Self.ntsc))
            }
        }

        @Test
        func `SMPTE_ST_12.Timecode.Nominal.counting(_:) makes no allocation`() {
            Self.record("SMPTE_ST_12.Timecode.Nominal.counting(_:)", expected: 0) {
                Benchmark.consume(SMPTE_ST_12.Timecode.Nominal.counting(Self.ntsc))
            }
        }

        @Test
        func `SMPTE_ST_12.Timecode.frame makes no allocation`() {
            Self.record("SMPTE_ST_12.Timecode.frame", expected: 0) {
                Benchmark.consume(Self.timecode.frame)
            }
        }

        @Test
        func `SMPTE_ST_12.Timecode.description makes one allocation`() {
            Self.record("SMPTE_ST_12.Timecode.description", expected: 1) {
                Benchmark.consume(Self.timecode.description)
            }
        }
    }
#endif
