// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WeatherMapSwift",
    platforms: [.macOS(.v13), .iOS(.v16)],
    products: [.library(name: "WeatherMapCore", targets: ["WeatherMapCore"])],
    targets: [
        .target(name: "WeatherMapCore"),
        .testTarget(name: "WeatherMapCoreTests", dependencies: ["WeatherMapCore"])
    ]
)
