import ProjectDescription

let project = Project(
    name: "Mirror",
    targets: [
        .target(
            name: "Mirror",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.Mirror",
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                    "NSCameraUsageDescription": "This app needs access to camera to provide mirror functionality.",
                    "UIStatusBarStyle": "UIStatusBarStyleLightContent",
                    "UIViewControllerBasedStatusBarAppearance": false,
                    "UISupportedInterfaceOrientations": [
                        "UIInterfaceOrientationPortrait",
                        "UIInterfaceOrientationPortraitUpsideDown",
                        "UIInterfaceOrientationLandscapeLeft",
                        "UIInterfaceOrientationLandscapeRight"
                    ],
                ]
            ),
            buildableFolders: [
                "Mirror/Sources",
                "Mirror/Resources",
            ],
            dependencies: []
        ),
        .target(
            name: "MirrorTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.MirrorTests",
            infoPlist: .default,
            buildableFolders: [
                "Mirror/Tests"
            ],
            dependencies: [.target(name: "Mirror")]
        ),
    ]
)
