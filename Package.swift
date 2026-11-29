// swift-tools-version:5.9

import PackageDescription

let mainURL = "https://sf3-fe-tos.pglstatp-toutiao.com/obj/csj-sdk-static/Public"

let package = Package(
    name: "GMSigmobAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(
            name: "GMSigmobAdapter",
            targets: ["GMSigmobAdapter"]
        )
    ],
    dependencies: [
        .package(url: "git@github.com:volcengine/Ads-CN.git", from: "7.9.10")
    ],
    targets: [
        .binaryTarget(
            name: "GMSigmobAdapter",
            url: "\(mainURL)/CSJMSigmobAdapter/5.1.4.0/CSJMSigmobAdapter.zip",
            checksum: "baa8d610f3245e302a99749d0d9a69ab69a0aa3627caddd1405009183d67d7be"
        ),
        .testTarget(
            name: "GMSigmobAdapterTests",
            dependencies: ["GMSigmobAdapter"]
        )
    ]
)
