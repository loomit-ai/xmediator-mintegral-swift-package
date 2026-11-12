// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "XMediatorMintegral",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "XMediatorMintegral", targets: ["XMediatorMintegralTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Mintegral-official/MintegralAdSDK-Swift-Package.git", exact: "8.1.9"),
        .package(url: "https://github.com/x3mads/xmediator-swift-package.git", .upToNextMajor(from: "1.145.0")),
    ],
    targets: [
        .target(
            name: "XMediatorMintegralTarget",
            dependencies: [
                .target(name: "XMediatorMintegral"),
                .product(name: "XMediator", package: "xmediator-swift-package"),
                .product(name: "MintegralAdSDK", package: "MintegralAdSDK-Swift-Package"),
            ],
            path: "XMediatorMintegralTarget",
            linkerSettings: []
        ),
        .binaryTarget(
            name: "XMediatorMintegral",
            url: "https://ios-artifact-registry.x3mads.com/cocoapods/XMediatorMintegral/XMediatorMintegral-8.1.9.0.zip",
            checksum: "d7620ed8944ab3c80a8d2bd993d8c128e83b94de0d6fad83037b6de795b856dc"
        ),
    ]
)
