// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "XMediatorMintegral",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "XMediatorMintegral", targets: ["XMediatorMintegralTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Mintegral-official/MintegralAdSDK-Swift-Package.git", exact: "8.2.0"),
        .package(url: "https://github.com/x3mads/xmediator-swift-package.git", .upToNextMajor(from: "1.163.0")),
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
            url: "https://ios-artifact-registry.x3mads.com/cocoapods/XMediatorMintegral/XMediatorMintegral-8.2.0.0.zip",
            checksum: "394398d8119cfe2bea1a862b89875f42ac269a863451f92ef8f274a9e7c152f5"
        ),
    ]
)
