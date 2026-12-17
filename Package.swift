// swift-tools-version: 6.4

import PackageDescription

let package = Package(
  name: "LittleC",
  platforms: [.macOS(.v14), .iOS(.v15), .tvOS(.v15), .watchOS(.v9), .macCatalyst(.v15)],
  products: [
    .library(name: "LittleC", targets: ["LittleC"]),
    .library(name: "PlatformC", targets: ["PlatformC"]),
  ],
  targets: [
    // modulemap to c header directly
    .target(name: "BigC"),
    .target(
      name: "LittleC",
      dependencies: [
        "BigC",
      ],
      swiftSettings: [
        .define("APPLE", .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .macCatalyst])),
        .define("UNIX_BSD", .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .macCatalyst])),
        .enableExperimentalFeature("Extern"),
      ]
    ),
    .target(
      name: "PlatformC",
      swiftSettings: [
        .define("APPLE", .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .macCatalyst])),
      ]
    ),
    .testTarget(
      name: "BigCTests",
      dependencies: [
        "BigC",
      ],
      swiftSettings: [
        .swiftLanguageMode(.v5),
      ]
    ),
    .testTarget(
      name: "LittleCTests",
      dependencies: [
        "LittleC",
        "PlatformC",
      ],
      swiftSettings: [
        .swiftLanguageMode(.v5),
      ]
    ),
  ]
)

