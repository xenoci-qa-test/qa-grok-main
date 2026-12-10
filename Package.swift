// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "QACore",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.library(name: "QACore", targets: ["QACore"])],
    targets: [
        .target(name: "QACore"),
        .testTarget(name: "QACoreTests", dependencies: ["QACore"])
    ]
)
