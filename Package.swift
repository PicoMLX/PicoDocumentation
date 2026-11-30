// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "PicoDocumentation",
    products: [
        .library(name: "PicoDocumentationSkills", targets: ["PicoDocumentationSkills"])
    ],
    targets: [
        .target(
            name: "PicoDocumentationSkills",
            resources: [.copy("Skills")]
        ),
        .testTarget(
            name: "PicoDocumentationSkillsTests",
            dependencies: ["PicoDocumentationSkills"]
        )
    ]
)
