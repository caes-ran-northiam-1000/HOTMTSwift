// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "HoldOnToMyTexts",
    platforms: [
        .macOS(.v14),
        .iOS(.v17)
    ],
    products: [
        .executable(name: "HoldOnToMyTexts", targets: ["HoldOnToMyTexts"])
    ],
    targets: [
        .executableTarget(
            name: "HoldOnToMyTexts",
            path: "HoldOnToMyTexts",
            exclude: ["Resources/Info.plist"],
            resources: [
                .process("Resources/Assets.xcassets"),
                .process("Resources/Localizable.xcstrings")
            ]
        ),
        .testTarget(
            name: "HoldOnToMyTextsTests",
            dependencies: ["HoldOnToMyTexts"],
            path: "HoldOnToMyTextsTests"
        )
    ]
)
