# arc

Use this package when you need to store or pass around a circular arc as plain data: a center, a non-negative radius, and a signed angular interval.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/arc", branch: "main")`
- `.product(name: "Arc", package: "arc")`
- `.product(name: "Arc Test Support", package: "arc")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Arc` (library)
- `Arc Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Arc

- `Arc` (struct)

### Arc_Test_Support

- `Arc.Laws` (enum)

## Laws

- `Arc.Laws.composition(_:_:then:)`
- `Arc.Laws.identity(_:)`
