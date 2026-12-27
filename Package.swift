// swift-tools-version:5.9
// Swift Package for the HiTechCloud PDP Suite — Consent API SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudPdp",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudPdp", targets: ["HiTechCloudPdp"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudPdp",
            path: "swift/Sources/HiTechCloudPdp"
        ),
        .testTarget(
            name: "HiTechCloudPdpTests",
            dependencies: ["HiTechCloudPdp"],
            path: "swift/Tests/HiTechCloudPdpTests"
        ),
        .executableTarget(
            name: "HiTechCloudPdpExample",
            dependencies: ["HiTechCloudPdp"],
            path: "swift/Examples/Basic"
        ),
    ]
)
