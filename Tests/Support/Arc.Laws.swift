public import Arc

extension Arc {
    public enum Laws {}
}

extension Arc.Laws where Point: Equatable {
    public static func identity(_ arc: Arc) -> Bool {
        arc.map { $0 } == arc
    }

    public static func composition<Middle, Result: Equatable>(
        _ arc: Arc,
        _ first: (Point) -> Middle,
        then second: (Middle) -> Result
    ) -> Bool {
        arc.map(first).map(second) == arc.map { second(first($0)) }
    }
}
