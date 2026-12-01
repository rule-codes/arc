# arc

Use this package when you need to store or pass around a circular arc as plain data: a center, a non-negative radius, and a signed angular interval. Start from `Arc<Point, Radius, Angular>`. It does no geometry. It does not interpret `Point` or compute endpoints, length, bounds or containment. For those, use the arc in swift-geometry. For an arc of an ellipse, use the arc in swift-ellipse.

## Laws

- The sign of the interval's amount is the direction of travel. `Arc.reversed()` keeps `center` and `radius` and replaces the interval with one that starts at the old end and has the negated amount. When the endpoint arithmetic is exact, reversing twice gives back the original arc.
- Arcs are never normalized. A zero radius is valid, and so is a full turn. Nothing clamps the amount to a single turn or wraps the start angle.
- Equality and hashing compare the stored fields, not the points an arc traces. Two arcs that trace the same set of points but have different starts, or run in opposite directions, are not equal.
- Decoding enforces the same invariants as construction. It rejects a negative radius and any non-finite start, amount or end angle.
