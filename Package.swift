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
        .package(url: "git@github.com:volcengine/Ads-CN.git", from: "7.8.15")
    ],
    targets: [
        .binaryTarget(
            name: "GMSigmobAdapter",
            url: "\(mainURL)/CSJMSigmobAdapter/5.1.4.0/CSJMSigmobAdapter.zip",
            checksum: "16c29272308b54a7586161aba58c7e47202c64e9e6b425a94af9503b5e88d6e5"
        ),
        .testTarget(
            name: "GMSigmobAdapterTests",
            dependencies: ["GMSigmobAdapter"]
        )
    ]
)
