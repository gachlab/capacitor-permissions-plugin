// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "GachlabCapacitorPermissions",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "GachlabCapacitorPermissions",
            targets: ["DevicePermissionsPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "DevicePermissionsPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Plugin"),
        .testTarget(
            name: "DevicePermissionsPluginTests",
            dependencies: ["DevicePermissionsPlugin"],
            path: "ios/PluginTests")
    ]
)
