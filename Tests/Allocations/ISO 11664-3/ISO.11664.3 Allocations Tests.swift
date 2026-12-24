#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO
    import ISO_11664_3
    import Testing

    extension Allocations {
        static let power: [Double] = [0.25, 0.5, 1, 0.5, 0.25]

        @Test
        func `ISO.11664.3.Tristimulus.init(_:from:by:observer:) makes no allocation`() {
            Self.record("ISO.`11664`.`3`.Tristimulus.init(_:from:by:observer:)", expected: 0) {
                Benchmark.consume(
                    ISO.`11664`.`3`.Tristimulus(Self.power, from: 500, by: 10, observer: .analytic)
                )
            }
        }
    }
#endif
