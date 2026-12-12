#if (os(macOS) || os(Linux)) && !DEBUG
    import Arc
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Arc counted by hand`() throws {
            let radius = try Magnitude<Double>(validating: 2)
            let interval = try Angle.Sweep<Double>(start: .zero, amount: .pi.half)
            let arc = Arc(center: 1, radius: radius, interval: interval)
            Self.record("Arc.init(center:radius:interval:)", expected: 0) {
                Benchmark.consume(Arc(center: 1, radius: radius, interval: interval))
            }
            Self.record("Arc.map(_:)", expected: 0) {
                Benchmark.consume(arc.map { $0 + 1 })
            }
            Self.record("Arc.reversed()", expected: 0) {
                do { Benchmark.consume(try arc.reversed()) } catch {}
            }
        }
    }
#endif
