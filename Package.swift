// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "RCTIndoorAtlas",
    platforms: [.iOS("15.1")],
    products: [
        .library(name: "RCTIndoorAtlas", targets: ["RCTIndoorAtlas"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
        .package(name: "RCTCordova", path: "../RCTCordova")
    ],
    targets: [
        .binaryTarget(
            name: "IndoorAtlas",
            path: "src/ios/IndoorAtlas/IndoorAtlas.xcframework"
        ),
        .target(
            name: "RCTIndoorAtlas",
            dependencies: [
                "IndoorAtlas",
                .product(name: "RCTCordova", package: "RCTCordova"),
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
            ],
            path: "src/ios",
            exclude: [
                "IndoorAtlas"
            ],
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("CFNetwork"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("CoreMotion"),
                .linkedFramework("CoreBluetooth"),
                .linkedFramework("Security"),
                .linkedFramework("SystemConfiguration"),
                .linkedLibrary("z"),
                .linkedLibrary("c++")
            ]
        )
    ]
)
