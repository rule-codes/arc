// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "arc",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Arc", targets: ["Arc"]), .library(name: "Arc Test Support", targets: ["Arc Test Support"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/magnitude", branch: "main"),
        .package(url: "https://github.com/rule-codes/angle", branch: "main"),
    ],
    targets: [
        .target(
            name: "Arc",
            dependencies: [
                .product(name: "Magnitude", package: "magnitude"),
                .product(name: "Angle", package: "angle"),
            ]
        ),
        .target(
            name: "Arc Test Support",
            dependencies: [.target(name: "Arc")],
            path: "Tests/Support"
        ),
        .testTarget(name: "Arc Tests", dependencies: [.target(name: "Arc Test Support"), .target(name: "Arc")]),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
