// swift-tools-version: 5.10
// Root manifest so the package can be added by URL; the sources live in AIDUIKit/.

import PackageDescription

let package = Package(
    name: "AIDUIKit",
    platforms: [.iOS(.v16), .macOS(.v13), .tvOS(.v16), .watchOS(.v9)],
    products: [
        .library(
            name: "AIDUIKit",
            targets: ["AIDUIKit"]
        ),
    ],
    targets: [
        .target(
            name: "AIDUIKit",
            path: "AIDUIKit/Sources/AIDUIKit"
        ),
        .testTarget(
            name: "AIDUIKitTests",
            dependencies: ["AIDUIKit"],
            path: "AIDUIKit/Tests/AIDUIKitTests"
        ),
    ]
)
