import SwiftUI

struct DeviceProfile: Identifiable, Hashable {
    let id: String
    let name: String
    let subtitle: String
    let aspectRatio: CGFloat
    let hasDynamicIsland: Bool

    static let iPhone18ProMax = DeviceProfile(
        id: "iphone-18-pro-max",
        name: "iPhone 18 Pro Max",
        subtitle: "Large-screen experience",
        aspectRatio: 9.0 / 19.5,
        hasDynamicIsland: true
    )

    static let available: [DeviceProfile] = [
        .iPhone18ProMax,
        DeviceProfile(
            id: "iphone-pro",
            name: "iPhone Pro",
            subtitle: "Pro-sized experience",
            aspectRatio: 9.0 / 19.5,
            hasDynamicIsland: true
        ),
        DeviceProfile(
            id: "iphone-standard",
            name: "iPhone",
            subtitle: "Standard experience",
            aspectRatio: 9.0 / 19.5,
            hasDynamicIsland: true
        )
    ]
}
