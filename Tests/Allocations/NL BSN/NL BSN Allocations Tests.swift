#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import NL_BSN
    import Testing

    extension Allocations {
        @Test
        func `NL.BSN.init(_:)`() {
            Self.record("NL.BSN.init(_:)", expected: 0) {
                do { Benchmark.consume(try NL.BSN("111222333")) } catch {}
            }
        }

        @Test
        func `NL.BSN.description`() throws {
            let bsn = try NL.BSN("111222333")
            Self.record("NL.BSN.description", expected: 0) { Benchmark.consume(bsn.description) }
        }

        @Test
        func `NL.BSN.Eleven.isSatisfied(by:)`() {
            let digits: [UInt8] = [1, 1, 1, 2, 2, 2, 3, 3, 3]
            Self.record("NL.BSN.Eleven.isSatisfied(by:)", expected: 0) {
                Benchmark.consume(NL.BSN.Eleven.isSatisfied(by: digits))
            }
        }
    }
#endif
