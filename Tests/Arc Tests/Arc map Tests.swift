import Arc
import Arc_Test_Support
import Testing

extension `Arc Tests` {
    @Suite struct `Arc map` {
        @Test func `Mapping the points keeps the rest`() throws {
            let arc = Arc(center: 1, radius: try Magnitude(validating: 2), interval: try Angle.Sweep<Double>(start: .zero, amount: .pi.half))
            let identity = Arc<Int, Int, Double>.Laws.identity(arc)
            let composition = Arc<Int, Int, Double>.Laws.composition(arc, { $0 + 1 }, then: { $0 * 2 })
            #expect(identity)
            #expect(composition)
        }
    }
}
