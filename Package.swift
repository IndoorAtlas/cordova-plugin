// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "cordova-plugin-indooratlas",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "cordova-plugin-indooratlas", targets: ["cordova-plugin-indooratlas"])
    ],
    dependencies: [
        // This must be included as a dependency, with this format for it to work.
        .package(url: "https://github.com/apache/cordova-ios.git", branch: "master"),
        .package(url: "https://github.com/IndoorAtlas/ios-spm.git", exact: "3.8.2-beta")
    ],
    targets: [
        .target(
            name: "cordova-plugin-indooratlas",
            dependencies: [
                .product(name: "Cordova", package: "cordova-ios"),
                .product(name: "IndoorAtlas", package: "ios-spm")
            ],
            path: "src/ios",
            resources: [],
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
