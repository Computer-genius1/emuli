# Emuli

**Emuli brings an iPhone-inspired experience to iPad.**

Emuli is an experimental, native iPadOS interface environment exploring how familiar iPhone layouts and interactions can be presented on a larger display. The first preview establishes the visual foundation and a modular device-profile system, beginning with an iPhone 18 Pro Max-inspired profile.

## Project status

Early development — the current build is a visual prototype, not an iOS emulator.

### Current foundation

- Native SwiftUI application for iPad.
- iOS 16.0 deployment target.
- Modular device-profile definitions.
- Initial iPhone 18 Pro Max-inspired screen layout.
- Prototype home screen, app icons, dock, status area, profile picker, and Control Center overlay.
- GitHub Actions workflow for an unsigned iOS build and IPA artifact.

### Planned direction

- More accurate, configurable device canvases and safe-area layouts.
- Lock screen and home screen customization.
- Interactive prototype apps and system-style panels.
- Additional device profiles and display scaling options.
- Accessibility, landscape behavior, and performance refinement.
- Automated build and release validation.

## Compatibility

The project targets iPadOS 16.0 and later. A13 Bionic and newer iPads are the intended hardware baseline; actual compatibility and performance will be validated on physical devices as development progresses.

## Important technical scope

Emuli is an iPadOS application that recreates selected iPhone-inspired interface elements. Ordinary third-party apps cannot replace iPadOS, boot Apple's proprietary iOS, or gain unrestricted access to iPhone-only system frameworks. Emuli does not claim to virtualize or run the full iOS operating system.

The iPhone 18 Pro Max profile is a design target and does not imply that every hardware feature or exact device specification is reproduced.

## Building

The Xcode project is generated from [project.yml](project.yml) using [XcodeGen](https://github.com/yonaskolb/XcodeGen).

```sh
brew install xcodegen
xcodegen generate
xcodebuild -project Emuli.xcodeproj -scheme Emuli -destination 'generic/platform=iOS' CODE_SIGNING_ALLOWED=NO build
```

Every push to `main`, pull request targeting `main`, or manual workflow dispatch starts the iOS build workflow. Successful builds upload an unsigned IPA artifact. An unsigned IPA is not directly installable until it is signed with an appropriate development or distribution identity.

## License

Emuli is distributed under the GNU General Public License v3.0. See [LICENSE](LICENSE).
