## 2.1.2

### Fixed
- **Android Xiaomi HyperOS / OEM root false positives** — replaced blanket `RootBeer.isRooted` (`checkForRWPaths`, `checkForDangerousProps`, `detectPotentiallyDangerousApps`, and standalone `test-keys`/`dev-keys`/`ro.debuggable` checks) with high-confidence root signals (`detectRootManagementApps`, `checkForSuBinary`, `checkForMagiskBinary`, `checkForRootNative`, `checkSuExists`, and explicit `su`/Magisk/KernelSU/APatch paths).
- **Android main-thread blocking on `getInfo`** — moved `DeviceInfo.collectDeviceInfo()` execution onto `Dispatchers.IO` and removed redundant `which su` subprocess calls.
- **Android emulator false positives** — removed `QC_Reference_Phone` board check and tightened Nox identifier matching to avoid matching unrelated device codenames containing `"nox"`.
- **iOS SSV jailbreak false positives** — removed legacy `checkSandboxIntegrity()` system-directory symlink probe while retaining `/var/jb`, jailbreak paths, and `dyld` injection checks.

## 2.1.1

### Fixed
- **Android emulator false positives & coverage** — removed OEM false-positive `Build.HOST.startsWith("Build")` check and duplicate `google_sdk` check, anchored emulator file paths to `/`, and added modern AVD (`sdk_gphone`, `emu64`, `cutf_cvm`) and BlueStacks signatures.
- **Android root detection on API 34/35+** — added `dev-keys`, `ro.debuggable == "1"`, and Magisk/KernelSU/APatch path checks alongside `test-keys` and `RootBeer`.
- **Android MIUI developer mode false positive** — `persist.sys.development_options` now checks strictly for `"1"` / `"true"` instead of non-empty string.

## 2.1.0

### Changed
- Standardized all `DeviceInfo` model properties, Kotlin map keys, and Swift dictionary keys to strict camelCase (`isMiui`, `isGms`, `isHms`, `isHmos`, `isTv`). Deprecated getters are preserved for backward compatibility.
- Adopted Dart 3.13+ constructor declaration syntax across the codebase (`new()`, `const new _()`, `factory()`).
- Updated Android and iOS root/jailbreak detection:
  - iOS: added rootless jailbreak paths (`/var/jb/basebin`, `/var/jb/usr/lib/ellekit`), POSIX `stat()` system check to prevent Objective-C swizzling bypasses, and ElleKit dynamic library detection.
  - Android: added `/su/bin/su`, `/data/local/tmp/su`, `/system/xbin/daemonsu` paths, fallback execution for `which su`, and `zygisk`/`kernelsu` signatures to hook inspection.
- Enhanced emulator detection with modern Android Studio / Google API signatures (`sdk_gphone`, `cuttlefish`, `goldfish`).

### Added
- Added `updateBadge` and `requestBadgeUpdate` convenience aliases on `DeviceHelpers`.
- Added `DeviceHelpersPlatform` typedef on the platform interface.

## 2.0.1

### Changed
- Android plugin Gradle is Kotlin DSL (`build.gradle.kts`), matching the Flutter 3.47 plugin template. The plugin-level Gradle 8.3 wrapper is removed. The example app keeps Gradle 9.3.1.
- Example iOS scene delegate is `$(PRODUCT_MODULE_NAME).SceneDelegate`.
- CocoaPods spec version matches the package version.
- `very_good_analysis` 11.

### Added
- Example `integration_test` that calls `DeviceHelpers.getInfo()`.

## 2.0.0

- Version bump only. No API change from 1.8.0.

## 1.8.0

### Fixed
- **Android `badgeUpdate` hung forever** — the method channel reply was never sent, so the Dart `Future` never completed.
- **Android plugin reuse** — `coroutineScope` is recreated in `onAttachedToEngine`. Cancelling it on detach previously left `getIdfa` unable to run after hot restart.
- **Android `osVersion` / `sdkVersion`** — values were swapped. `osVersion` is now `Build.VERSION.RELEASE` and `sdkVersion` is the API level.
- **Android GMS/HMS false negatives on API 30+** — added `<queries>` package visibility for Play services and HMS.
- **Dart** — `getIdfa`, badge, and settings calls now wrap `PlatformException` / `MissingPluginException` in `DeviceInfoException` instead of leaking codec errors.
- **iOS badge** — `updateBadge` no longer depends on an in-memory flag that reset to `false` after process restart. Authorization is read from `UNUserNotificationCenter` settings.
- **iOS debug mode** — simulators and missing App Store receipts are no longer treated as debug. Aligns with the Android 1.7.0 behavior.
- **LICENSE** — replaced the placeholder text with the MIT license referenced by the README and podspec.

### Changed
- Android Gradle: Java 17, `minSdk` 24, AGP 9.1 / Gradle 9.3, built-in Kotlin (Flutter 3.47).
- Updates the minimum supported SDK version to Flutter 3.47 / Dart 3.13.
- Removed hard Huawei `hwid` and `play-services-base` compile dependencies. HMS advertising IDs still work via reflection when the host app ships HMS.
- iOS badge updates use `UNUserNotificationCenter.setBadgeCount` on iOS 16+.
- iOS jailbreak detection no longer probes `cydia://` / `sileo://` URL schemes (App Store `LSApplicationQueriesSchemes` risk).
- Web implementation class renamed to `DeviceHelpersWeb` (Flutter plugin template).
- `PlatformInterface.verifyToken` replaced with `PlatformInterface.verify`.
- Privacy manifest declares Device ID collection and file-timestamp access used by sandbox checks.

### Added
- Unit tests for models, method channel mapping, and the public `DeviceHelpers` facade.

## 1.7.7

### Added
- **iOS Swift Package Manager**: `ios/device_helpers/Package.swift` with `FlutterFramework` dependency for Flutter 3.41+.
- Dual `Flutter` / `FlutterFramework` imports in `SwiftDeviceHelpers.swift` for CocoaPods and SPM builds.

### Changed
- iOS minimum deployment target aligned to **13.0** (podspec and SPM).
- `pubspec.yaml` requires `flutter: ">=3.41.0"`.
- CocoaPods podspec sources point at `device_helpers/Sources/device_helpers/`.

### Removed
- Legacy `ios/Classes` and `ios/Resources` layout (Swift-only plugin registration via `@objc(DeviceHelpers)`).

## 1.7.5

### Fixed
- **Critical: Android `isDeveloperModeEnabled` always false** — the native Android code was sending the JSON key `isDeveloper_mode_enabled`, while the Dart model expects `isDeveloperModeEnabled`. The flag now correctly reflects the device state. This was a residual case of the JSON key naming mismatch class of bugs fixed in 1.7.1.
- **Android plugin leak**: `coroutineScope` is now cancelled in `onDetachedFromEngine`, and its `Job` is upgraded to a `SupervisorJob` so that a failed coroutine no longer cancels siblings.
- **Dart null-safety**: `MethodChannelHelpers.getInfo()` no longer force-unwraps the channel response. A `null` payload is wrapped in a `DeviceInfoException` instead of crashing with a `Null check operator used on a null value` runtime error.

### Improved
- **iOS sandbox check**: `checkSandboxIntegrity` no longer attempts to write a probe file to `/private/jailbreak.txt`. The previous write+cleanup pattern could leave a residual file on jailbroken devices and triggered anti-tamper heuristics in security review pipelines. Detection now relies on read-only attribute inspection of well-known system paths.
- **Dart**: `requestTrackingAuthorization` now uses a typed `invokeMethod<int>` call instead of relying on the dynamic codec for the status integer.
- **Code Quality**: Removed unused imports (`android.os.Build`, `android.provider.Settings`, `androidx.annotation.RequiresApi`) and a stray semicolon from `DeviceHelpers.kt`. Replaced one-line `if (...) return X;` early exits in the web implementation with explicit blocks for readability and tooling consistency.

## 1.7.4

### Fixed
- **Hook Detection False Positives**: `isHookDetected` no longer flags clean, non-rooted/non-jailbroken devices.
  - Removed overly broad substring matches (`hook`, `inject`, bare `gadget`, `theos`) that matched benign system libraries, analytics SDKs and accessibility frameworks.
  - Detection now relies on specific module names only: `frida-agent`, `frida-gadget`, `libfrida`, `libsubstrate`, `libsubstitute`, `libxposed`, `libcycript`, `MobileSubstrate`, `SubstrateLoader`, `TweakInject`.

### Improved
- **Performance**: `isHookDetected` result is now memoized after the first call on both Android and iOS, avoiding repeated `/proc/self/maps` parses and dyld image scans on every device-info request.
- **Android**: Removed the legacy `Runtime.exec("ps")` call from `isFridaDetected`. Android 8+ blocks process enumeration for non-system apps, so the call wasted a fork+exec on every check and yielded false negatives. Frida is now detected through filesystem artifacts and `/proc/self/maps` only.
- **Code Quality**: Extracted a shared `mapsContainsAny` helper (Android) and a `detectHookingFrameworks` aggregator (both platforms). Replaced one-line `if (...) return true` early exits with explicit blocks.

## 1.7.3

### Fixed
- **Android**: `isDeveloperModeEnabled` now correctly detects developer mode on MIUI (Xiaomi) devices
  - Added `Settings.Secure` namespace fallback for devices storing settings there
  - Added MIUI-specific system property check (`persist.sys.development_options`)
  - Fixes issue where developer mode was not detected on Xiaomi devices even when enabled

### Improved
- **iOS Jailbreak Detection**: Added comprehensive rootless jailbreak detection (iOS 15+)
  - Added `/var/jb/` and related rootless jailbreak paths
  - Added modern package managers: Sileo, Zebra, Installer
  - Added Substitute/TweakInject library detection
  - Added dpkg/apt package system paths
  - Enhanced with additional system paths for better coverage

## 1.7.2

### Fixed
- **iOS Build Error**: Removed deprecated `fork()` system call that was causing compilation errors
  - `fork()` is unavailable in modern iOS: "Please use threads or posix_spawn*()"
  - Replaced with symbolic link manipulation check for jailbreak detection
  - Added restricted path checks for enhanced sandbox integrity verification

### Improved
- **iOS Security**: Modern jailbreak detection methods following current iOS best practices
  - File system write tests
  - Symbolic link manipulation detection
  - Restricted system path accessibility checks
  - Compliant with App Store guidelines

## 1.7.1

### Fixed
- **Critical: JSON Key Naming Mismatch** - Fixed inconsistent JSON key naming between native and Dart code
  - Android: Changed `isGms` → `isGMS`, `isHms` → `isHMS`, `isMiui` → `isMIUI`, `isHmos` → `isHMOS`, `isTv` → `isTV`
  - iOS: Changed `isGms` → `isGMS`, `isHms` → `isHMS`, `isMiui` → `isMIUI`, `isHmos` → `isHMOS`, `isTv` → `isTV`
  - This caused all these boolean flags to always return `false` regardless of actual device state
  - **Impact**: Honor and other devices with GMS were incorrectly reporting `isGMS: false` even when Google Play Services was available

### Improved
- **Code Quality**: Removed debug logging statements for production readiness
- **Performance**: Simplified GMS availability check logic
- **Readability**: Cleaner code structure in device info methods

## 1.7.0

### Added
- **Reflection-Based API Checks**: GMS/HMS availability checks now use reflection to avoid hard dependencies
  - Eliminates mandatory dependency on Google Play Services libraries
  - Eliminates mandatory dependency on Huawei Mobile Services libraries
  - Reduces APK size and dependency conflicts
- **Fallback Detection Pattern**: Two-tier detection system for GMS/HMS
  - Primary: Reflection-based API availability check (most accurate)
  - Fallback: Package manager check with enabled state validation
  - Works on devices without GMS/HMS libraries

### Changed
- **GMS Detection**: Now accepts `SERVICE_VERSION_UPDATE_REQUIRED` (code 2) and `SERVICE_UPDATING` (code 18) as available
  - Fixes false negatives on Honor and similar devices with outdated GMS
  - More tolerant of devices requiring GMS updates
- **HMS Detection**: Improved with same fallback pattern as GMS
- **Debug Mode Detection** (Android): Fixed logic that incorrectly flagged emulators as debug mode
  - Now checks debugger attachment instead of emulator status
  - Production builds on emulators no longer report as debug mode
- **Debug Mode Detection** (iOS): Enhanced with additional checks
  - Added debugger attachment check
  - Added sandbox receipt validation
  - More accurate detection across different build configurations

### Improved
- **iOS Jailbreak Detection**: Enhanced sandbox integrity checks
  - Added `fork()` test for more reliable jailbreak detection
  - Improved sandbox violation detection with write tests
- **Android Error Handling**: Better exception handling in settings methods
  - Added try-catch blocks with detailed error messages
  - Stack traces included in error responses
  - Badge count validation (rejects negative values)
- **Code Quality**: Removed unused imports from Android code
  - Removed `GoogleApiAvailability` import (now using reflection)
  - Removed `HuaweiApiAvailability` import (now using reflection)
  - Removed `ConnectionResult` import (constants hardcoded)

### Fixed
- **Honor Devices**: GMS now correctly reports as available on Honor phones with slightly outdated Google Play Services
- **Build Isolation**: Plugin no longer requires GMS/HMS SDKs to compile
- **False Positives**: Emulators running production builds no longer incorrectly report debug mode

## 1.6.0

### Added
- **Security Checks**: Comprehensive security detection for Android and iOS
  - Debug mode detection
  - USB debugging detection
  - Debugger attached detection
  - Hook framework detection (Xposed, Frida, Substrate, Cycript)
- **Enhanced GMS/HMS Detection**: More reliable Google and Huawei Mobile Services detection
- **Web Platform Support**: Full web platform implementation with browser and OS detection
- **Native OS Information**: OS name and SDK version now provided by native code

### Changed
- **Breaking**: Removed `numberOfProcessors` field
- **Breaking**: Migrated from `dart:html` to `package:web` for web platform
- **Improved**: Better error handling in Android `getPackageInfo` calls
- **Improved**: iOS developer mode detection
- **Improved**: More accurate jailbreak detection on iOS

### Fixed
- GMS detection now checks package existence before API availability
- HMS detection now uses same reliable method as GMS
- Developer mode detection on Android now uses correct settings
- iOS debugger detection using proper sysctl implementation
- Routing methods now properly return results to Flutter

## 0.0.1

* Initial release.
