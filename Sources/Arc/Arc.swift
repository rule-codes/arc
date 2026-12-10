public import Angle
public import Magnitude

@frozen public struct Arc<Point, Radius: Magnitude.Scalar, Angular: BinaryFloatingPoint> {
    public var center: Point
    public var radius: Magnitude<Radius>
    public var interval: Angle.Sweep<Angular>

    public init(center: Point, radius: Magnitude<Radius>, interval: Angle.Sweep<Angular>) {
        self.center = center
        self.radius = radius
        self.interval = interval
    }
}

extension Arc {
    public func reversed() throws(Angle.Sweep<Angular>.Error) -> Self {
        Self(center: center, radius: radius, interval: try interval.reversed())
    }
}

extension Arc {
    public func map<Result, Failure: Swift::Error>(
        _ transform: (Point) throws(Failure) -> Result
    ) throws(Failure) -> Arc<Result, Radius, Angular> {
        Arc<Result, Radius, Angular>(center: try transform(center), radius: radius, interval: interval)
    }
}

extension Arc: Equatable where Point: Equatable {}
extension Arc: Hashable where Point: Hashable, Radius: Hashable, Angular: Hashable {}
extension Arc: Sendable where Point: Sendable, Radius: Sendable, Angular: Sendable {}
#if !hasFeature(Embedded)
    extension Arc: Encodable where Point: Encodable, Radius: Encodable, Angular: Encodable {}
    extension Arc: Decodable where Point: Decodable, Radius: Decodable, Angular: Decodable {}
#endif
