import AppTrackingTransparency
import AdSupport
#if canImport(FlutterFramework)
import FlutterFramework
#elseif canImport(Flutter)
import Flutter
#endif
import UIKit
import UserNotifications
import Foundation
import Darwin
import MachO

// MARK: - Device Info Model

/**
 * DeviceInfo - iOS device information model
 * 
 * Comprehensive device information structure containing:
 * - App version and build information
 * - Device hardware and software details
 * - Security and environment checks
 * - Manufacturer and OS specific flags
 */
private struct DeviceInfo {
    /** App version string */
    let appVersion: String
    /** App build number */
    let appBuild: String
    /** App display name */
    let appName: String
    /** App bundle identifier */
    let appBundle: String
    /** Whether device is a tablet */
    let isTablet: Bool
    /** Unique device identifier */
    let uuid: String
    /** iOS version string */
    let osVersion: String
    /** Device manufacturer (Apple) */
    let manufacturer: String
    /** Device brand (iPhone/iPad) */
    let brand: String
    /** Device model identifier */
    let model: String
    /** Whether device is running in simulator */
    let isEmulator: Bool
    /** Whether device is running MIUI (not applicable for iOS) */
    let isMiui: Bool
    /** Whether Google Mobile Services are available (not applicable for iOS) */
    let isGms: Bool
    /** Whether Huawei Mobile Services are available (not applicable for iOS) */
    let isHms: Bool
    /** Whether device is running HarmonyOS (not applicable for iOS) */
    let isHmos: Bool
    /** Whether device is a TV (not applicable for iOS) */
    let isTv: Bool
    /** Whether developer mode is enabled */
    let isDeveloperModeEnabled: Bool
    /** Whether device is jailbroken */
    let isRooted: Bool
    /** Whether app is running in debug mode */
    let isDebugMode: Bool
    /** Whether USB debugging is enabled (iOS Developer Mode) */
    let isUsbDebuggingEnabled: Bool
    /** Whether debugger is attached */
    let isDebuggerAttached: Bool
    /** Whether hooking frameworks are detected */
    let isHookDetected: Bool
    
    /**
     * Converts device info to dictionary for Flutter communication
     * 
     * @return Dictionary representation of device information
     */
    var toDictionary: [String: Any] {
        return [
            "appVersion": appVersion,
            "appBuild": appBuild,
            "appName": appName,
            "appBundle": appBundle,
            "isTablet": isTablet,
            "uuid": uuid,
            "os": "ios",
            "osVersion": osVersion,
            "sdkVersion": UIDevice.current.systemVersion,
            "manufacturer": manufacturer,
            "brand": brand,
            "model": model,
            "isEmulator": isEmulator,
            "isMIUI": isMiui,
            "isGMS": isGms,
            "isHMS": isHms,
            "isHMOS": isHmos,
            "isTV": isTv,
            "isDeveloperModeEnabled": isDeveloperModeEnabled,
            "isRooted": isRooted,
            "isDebugMode": isDebugMode,
            "isUsbDebuggingEnabled": isUsbDebuggingEnabled,
            "isDebuggerAttached": isDebuggerAttached,
            "isHookDetected": isHookDetected
        ]
    }
}

// MARK: - Tracking Authorization Status

/**
 * TrackingStatus - App tracking transparency authorization status
 * 
 * Maps iOS tracking authorization status to integer values for Flutter communication
 */
private enum TrackingStatus: Int {
    /** User has not made a choice yet */
    case notDetermined = 0
    /** User is restricted from making changes */
    case restricted = 1
    /** User denied tracking permission */
    case denied = 2
    /** User authorized tracking */
    case authorized = 3
    /** Tracking is not supported on this device */
    case notSupported = 4
}

// MARK: - Main Plugin Class

/**
 * SwiftDeviceHelpers - Main Flutter plugin class for iOS
 * 
 * Handles all device-related operations including:
 * - Device information retrieval
 * - App settings navigation
 * - Badge management
 * - Tracking authorization
 * - Jailbreak detection
 * - Emulator detection
 */
@objc(DeviceHelpers)
public class SwiftDeviceHelpers: NSObject, FlutterPlugin {
    
    // MARK: - Properties
    
    /** Flag indicating whether badge updates are supported */
    private var isBadgeSupported = false
    
    // MARK: - Plugin Registration
    
    /**
     * Registers the plugin with Flutter
     * Sets up the method channel and creates plugin instance
     * 
     * @param registrar Flutter plugin registrar
     */
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "gece.dev/helpers",
            binaryMessenger: registrar.messenger()
        )
        let instance = SwiftDeviceHelpers()
        registrar.addMethodCallDelegate(instance, channel: channel)
        registrar.addApplicationDelegate(instance)
    }
    
    // MARK: - Method Channel Handler
    
    /**
     * Handles method calls from Flutter side
     * Routes different method calls to appropriate handlers
     * 
     * @param call The method call from Flutter
     * @param result The result callback to send response back to Flutter
     */
    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "appSettings":
            openAppSettings()
            result(nil)
            
        case "appNotificationSettings":
            openAppNotificationSettings()
            result(nil)
            
        case "getInfo":
            getDeviceInfo(result: result)
            
        case "badgeUpdate":
            handleBadgeUpdate(call: call, result: result)
            
        case "updateBadgeRequest":
            updateBadgeRequest(result: result)
            
        case "getIdfa":
            getIdfa(result: result)
            
        case "requestTrackingAuthorization":
            requestTrackingAuthorization(result: result)
            
        default:
            result(FlutterMethodNotImplemented)
        }
    }
    
    // MARK: - Application Delegate
    
    /**
     * Called when the application becomes active
     * Can be used for additional operations when app becomes active
     * 
     * @param application The UIApplication instance
     */
    public func applicationDidBecomeActive(_ application: UIApplication) {
        // Additional operations can be added here if needed
    }
}

// MARK: - Settings Management

/**
 * Settings management extension for SwiftDeviceHelpers
 * Handles navigation to system settings pages
 */
private extension SwiftDeviceHelpers {
    
    /**
     * Opens the app settings page
     * Navigates to iOS Settings app for the current app
     */
    func openAppSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else {
            print("Error: Could not create settings URL")
            return
        }
        
        UIApplication.shared.open(url) { success in
            if !success {
                print("Error: Failed to open app settings")
            }
        }
    }
    
    /**
     * Opens the app notification settings page
     * Uses iOS 16+ notification settings URL or falls back to general settings
     */
    func openAppNotificationSettings() {
        if #available(iOS 16.0, *) {
            guard let url = URL(string: UIApplication.openNotificationSettingsURLString) else {
                print("Error: Could not create notification settings URL")
                return
            }
            
            UIApplication.shared.open(url) { success in
                if !success {
                    print("Error: Failed to open notification settings")
                }
            }
        } else {
            openAppSettings()
        }
    }
}

// MARK: - Device Information

/**
 * Device information extension for SwiftDeviceHelpers
 * Handles device information collection and processing
 */
private extension SwiftDeviceHelpers {
    
    /**
     * Checks if the device is running in simulator
     * Uses compile-time target environment check
     * 
     * @return true if running in simulator, false otherwise
     */
    var isEmulator: Bool {
        #if targetEnvironment(simulator)
            return true
        #else
            return false
        #endif
    }
    
    /**
     * Gets the device model identifier
     * Uses uname system call to get machine identifier
     * 
     * @return Device model string
     */
    var deviceModel: String {
        var utsnameInstance = utsname()
        let result = uname(&utsnameInstance)
        
        guard result == 0 else {
            print("Error: Failed to get device model, uname returned: \(result)")
            return "Unknown"
        }
        
        return withUnsafePointer(to: &utsnameInstance.machine) { pointer in
            pointer.withMemoryRebound(to: CChar.self, capacity: 1) { charPointer in
                String(validatingUTF8: charPointer) ?? "Unknown"
            }
        }
    }
    
    /**
     * Retrieves comprehensive device information
     * Builds device info structure with all available information
     * 
     * @param result Flutter result callback to return device info
     */
    func getDeviceInfo(result: @escaping FlutterResult) {
        let info = Bundle.main.infoDictionary ?? [:]
        let device = UIDevice.current
        
        let deviceInfo = DeviceInfo(
            appVersion: info["CFBundleShortVersionString"] as? String ?? "N/A",
            appBuild: info["CFBundleVersion"] as? String ?? "N/A",
            appName: info["CFBundleDisplayName"] as? String ?? "N/A",
            appBundle: Bundle.main.bundleIdentifier ?? "N/A",
            isTablet: device.userInterfaceIdiom == .pad,
            uuid: device.identifierForVendor?.uuidString ?? "N/A",
            osVersion: device.systemVersion,
            manufacturer: "Apple",
            brand: device.userInterfaceIdiom == .pad ? "iPad" : "iPhone",
            model: deviceModel,
            isEmulator: isEmulator,
            isMiui: false,
            isGms: false,
            isHms: false,
            isHmos: false,
            isTv: false,
            isDeveloperModeEnabled: isLikelyDeveloperModeEnabled(),
            isRooted: isRooted(),
            isDebugMode: isDebugMode(),
            isUsbDebuggingEnabled: isUsbDebuggingEnabled(),
            isDebuggerAttached: isDebuggerAttached(),
            isHookDetected: isHookDetected()
        )
        
        result(deviceInfo.toDictionary)
    }
}

// MARK: - Badge Management

/**
 * Badge management extension for SwiftDeviceHelpers
 * Handles app badge count updates and permissions
 */
private extension SwiftDeviceHelpers {
    
    /**
     * Handles badge count update requests
     * Validates input and updates app badge count
     * 
     * @param call The method call containing badge count
     * @param result Flutter result callback
     */
    func handleBadgeUpdate(call: FlutterMethodCall, result: @escaping FlutterResult) {
        guard let badge = call.arguments as? Int else {
            result(FlutterError(code: "INVALID_ARGUMENT", 
                              message: "Badge must be an integer", 
                              details: nil))
            return
        }
        
        // Validate badge count range
        guard badge >= 0 else {
            result(FlutterError(code: "INVALID_ARGUMENT", 
                              message: "Badge count must be non-negative", 
                              details: nil))
            return
        }
        
        do {
            try updateBadge(badge: badge)
            result(nil)
        } catch {
            result(FlutterError(code: "BADGE_UPDATE_FAILED", 
                              message: "Failed to update badge: \(error.localizedDescription)", 
                              details: nil))
        }
    }
    
    /**
     * Requests badge update permission
     * Asks user for permission to update app badge count
     * 
     * @param result Flutter result callback
     */
    func updateBadgeRequest(result: @escaping FlutterResult) {
        UNUserNotificationCenter.current().requestAuthorization(options: .badge) { [weak self] granted, error in
            DispatchQueue.main.async {
                self?.isBadgeSupported = error == nil
                result(granted)
            }
        }
    }
    
    /**
     * Updates the app badge count
     * Sets the application icon badge number
     * 
     * @param badge The badge count to set
     * @throws Error if badge update fails
     */
    func updateBadge(badge: Int) throws {
        guard isBadgeSupported else {
            throw NSError(domain: "DeviceHelpers", 
                         code: 1001, 
                         userInfo: [NSLocalizedDescriptionKey: "Badge updates not supported"])
        }
        
        // Ensure we're on the main thread for UI updates
        if !Thread.isMainThread {
            DispatchQueue.main.sync {
                UIApplication.shared.applicationIconBadgeNumber = badge
            }
        } else {
            UIApplication.shared.applicationIconBadgeNumber = badge
        }
    }
}

// MARK: - Tracking Authorization

/**
 * Tracking authorization extension for SwiftDeviceHelpers
 * Handles App Tracking Transparency (ATT) framework operations
 */
private extension SwiftDeviceHelpers {
    
    /**
     * Gets the advertising identifier (IDFA)
     * Returns IDFA if tracking is authorized, nil otherwise
     * 
     * @param result Flutter result callback
     */
    func getIdfa(result: @escaping FlutterResult) {
        if #available(iOS 14.0, *) {
            // iOS 14+ uses App Tracking Transparency framework
            let isAuthorized = ATTrackingManager.trackingAuthorizationStatus == .authorized
            let idfa = isAuthorized ? ASIdentifierManager.shared().advertisingIdentifier.uuidString : nil
            result(idfa)
        } else {
            // iOS 13 and below uses legacy advertising tracking
            let isEnabled = ASIdentifierManager.shared().isAdvertisingTrackingEnabled
            let idfa = isEnabled ? ASIdentifierManager.shared().advertisingIdentifier.uuidString : nil
            result(idfa)
        }
    }
    
    /**
     * Requests tracking authorization from user
     * Shows system permission dialog for tracking authorization
     * 
     * @param result Flutter result callback
     */
    func requestTrackingAuthorization(result: @escaping FlutterResult) {
        if #available(iOS 14, *) {
            ATTrackingManager.requestTrackingAuthorization { status in
                DispatchQueue.main.async {
                    result(TrackingStatus(rawValue: Int(status.rawValue))?.rawValue ?? TrackingStatus.notSupported.rawValue)
                }
            }
        } else {
            result(TrackingStatus.notSupported.rawValue)
        }
    }
}

// MARK: - Hook Detection Cache

/**
 * Memoized hook-detection state.
 *
 * Hook detection inspects the dyld image list and a fixed set of
 * filesystem paths; both reflect process state that does not change
 * during the lifetime of the app. Caching the first result avoids
 * scanning loaded images on every device-info request.
 */
private enum HookDetectionCache {
    /// Cached value; `nil` until the first detection pass has completed.
    static var result: Bool?
}

// MARK: - Security

/**
 * Security extension for SwiftDeviceHelpers
 * Handles jailbreak detection and developer mode checks
 */
private extension SwiftDeviceHelpers{
    
    /**
     * Checks if developer mode is likely enabled
     * Uses indirect indicators to detect developer mode
     * 
     * @return true if developer mode is likely enabled, false otherwise
     */
    func isLikelyDeveloperModeEnabled() -> Bool {
        // Check for developer directory existence
        if FileManager.default.fileExists(atPath: "/Developer") {
            return true
        }
        
        return false
    }
    
    /**
     * Comprehensive jailbreak detection
     * Uses multiple methods to detect if device is jailbroken:
     * - Known jailbreak file/directory checks
     * - URL scheme checks
     * - Dynamic library injection checks
     * - Sandbox integrity checks
     * 
     * @return true if device is jailbroken, false otherwise
     */
    func isRooted() -> Bool {
        #if targetEnvironment(simulator)
        return false
        #endif

        var jailbreakDetected = false

        // 1. Check for known jailbreak files/directories
        let jailbreakPaths = [
            // Classic jailbreak paths
            "/Applications/Cydia.app",
            "/Library/MobileSubstrate/MobileSubstrate.dylib",
            "/bin/bash",
            "/usr/sbin/sshd",
            "/etc/apt",
            "/private/var/lib/apt/",
            "/usr/bin/ssh",
            "/usr/bin/apt",
            "/var/lib/dpkg/",
            "/var/cache/apt/",
            
            // Rootless jailbreak paths (iOS 15+)
            "/var/jb/",
            "/var/jb/usr/bin/apt",
            "/var/jb/Library/MobileSubstrate/",
            
            // Package managers
            "/Applications/Cydia.app",
            "/Applications/Sileo.app",
            "/Applications/Zebra.app",
            "/Applications/Installer.app",
            
            // Legacy jailbreak apps
            "/Applications/blackra1n.app",
            "/Applications/FakeCarrier.app",
            "/Applications/Icy.app",
            "/Applications/IntelliScreen.app",
            "/Applications/MxTube.app",
            "/Applications/RockApp.app",
            "/Applications/SBSettings.app",
            "/Applications/WinterBoard.app",
            
            // Substrate/Substitute
            "/Library/MobileSubstrate/DynamicLibraries/Veency.plist",
            "/Library/MobileSubstrate/DynamicLibraries/LiveClock.plist",
            "/usr/lib/libsubstitute.dylib",
            "/usr/lib/substitute-inserter.dylib",
            "/usr/lib/TweakInject.dylib",
            
            // Launch daemons
            "/System/Library/LaunchDaemons/com.ikey.bbot.plist",
            "/System/Library/LaunchDaemons/com.saurik.Cydia.Startup.plist",
            
            // Other indicators
            "/private/var/stash",
            "/private/var/tmp/cydia.log",
            "/usr/libexec/ssh-keysign",
            "/usr/libexec/sftp-server"
        ]
        
        for path in jailbreakPaths {
            if FileManager.default.fileExists(atPath: path) {
                jailbreakDetected = true
                break
            }
        }

        // 2. Check for jailbreak URL schemes
        let jailbreakURLSchemes = [
            "cydia://package/com.example.package",
            "cydia://",
            "sileo://",
            "zbra://"
        ]
        
        for scheme in jailbreakURLSchemes {
            if let url = URL(string: scheme) {
                if UIApplication.shared.canOpenURL(url) {
                    jailbreakDetected = true
                    break
                }
            }
        }

        // 3. Check for injected dynamic libraries (with proper memory management)
        let imageCount = _dyld_image_count()
        for i in 0..<imageCount {
            if let name = _dyld_get_image_name(i) {
                let path = String(cString: name)
                if path.contains("MobileSubstrate") || 
                   path.contains("SubstrateLoader") ||
                   path.contains("substitute") {
                    jailbreakDetected = true
                    break
                }
            }
        }

        // 4. Check sandbox integrity (safer approach)
        if !checkSandboxIntegrity() {
            jailbreakDetected = true
        }

        return jailbreakDetected
    }
    
    /**
     * Checks sandbox integrity using read-only inspection.
     *
     * The previous implementation attempted to write a probe file to
     * `/private/jailbreak.txt` and treated a successful write as a
     * compromised sandbox. That approach is intentionally removed:
     *   - A failed write may leave a residual file on jailbroken
     *     devices because the post-write cleanup runs only on success.
     *   - The write probe trips heuristic anti-tamper scanners in
     *     security review pipelines.
     *
     * Instead, this method inspects a list of system paths that are
     * always present on a stock iOS install. On a normal device the
     * sandbox returns the same attribute set as Apple ships; on a
     * jailbroken device some of these paths are replaced by symbolic
     * links pointing into the rootless prefix (e.g. `/var/jb/...`).
     *
     * @return true if the sandbox looks intact, false if a symlink
     * substitution suggests jailbreak-style tampering.
     */
    private func checkSandboxIntegrity() -> Bool {
        let restrictedPaths = [
            "/Applications",
            "/Library/Ringtones",
            "/Library/Wallpaper",
            "/usr/arm-apple-darwin9",
            "/usr/include",
            "/usr/libexec",
            "/usr/share"
        ]

        for path in restrictedPaths {
            do {
                let attributes = try FileManager.default.attributesOfItem(atPath: path)
                if attributes[.type] as? FileAttributeType == .typeSymbolicLink {
                    return false
                }
            } catch {
                // Expected: a sandboxed app cannot read attributes of
                // most system directories; treat as benign and skip.
                continue
            }
        }

        return true
    }
    
    /**
     * Checks if the app is running in debug mode
     * Uses multiple detection methods for accuracy
     * 
     * @return true if app is in debug mode, false otherwise
     */
    func isDebugMode() -> Bool {
        // Check 1: If running in emulator, it's debug mode
        if isEmulator {
            return true
        }
        
        // Check 2: Compile-time flags
        #if targetEnvironment(simulator) || DEBUG
        return true
        #endif
        
        // Check 3: Debugger attached
        if isDebuggerAttached() {
            return true
        }
        
        // Check 4: App Store receipt check (most reliable)
        if let receiptUrl = Bundle.main.appStoreReceiptURL {
            let receiptPath = receiptUrl.path
            if !FileManager.default.fileExists(atPath: receiptPath) {
                return true
            }
            // Check if receipt is a sandbox receipt (indicates development)
            if receiptPath.contains("sandboxReceipt") {
                return true
            }
        }
        
        // Check 5: Development provisioning profile
        if Bundle.main.path(forResource: "embedded", ofType: "mobileprovision") != nil {
            return true
        }
        
        return false
    }
    
    /**
     * Checks if USB debugging/Developer Mode is enabled
     * Detects developer environment indicators
     * 
     * @return true if developer mode is enabled, false otherwise
     */
    func isUsbDebuggingEnabled() -> Bool {
        // Check 1: Running with debugger
        if isDebuggerAttached() {
            return true
        }
        
        // Check 2: In simulator (developer environment)
        #if targetEnvironment(simulator)
        return true
        #endif
        
        // Check 3: Development provisioning profile
        if let provisioningPath = Bundle.main.path(forResource: "embedded", ofType: "mobileprovision") {
            if FileManager.default.fileExists(atPath: provisioningPath) {
                return true
            }
        }
        
        return false
    }
    
    /**
     * Checks if a debugger is currently attached to the process
     * Uses sysctl to detect debugger attachment
     * 
     * @return true if debugger is attached, false otherwise
     */
    func isDebuggerAttached() -> Bool {
        // Use sysctl to check for debugger
        var mib: [Int32] = [CTL_KERN, KERN_PROC, KERN_PROC_PID, getpid()]
        var info = kinfo_proc()
        var size = MemoryLayout<kinfo_proc>.stride
        
        let result = sysctl(&mib, u_int(mib.count), &info, &size, nil, 0)
        
        guard result == 0 else {
            return false
        }
        
        // Check if P_TRACED flag is set (indicates debugger is attached)
        // P_TRACED = 0x00000800
        let P_TRACED: Int32 = 0x00000800
        return (info.kp_proc.p_flag & P_TRACED) != 0
    }
    
    /**
     * Returns true when a known runtime instrumentation framework
     * (Frida, MobileSubstrate / Substitute, Cycript) is detected.
     *
     * The result is memoized across calls because the underlying
     * dyld image list and on-disk artifacts are stable for the
     * lifetime of the process.
     *
     * @return true if any hooking framework is detected, false otherwise
     */
    func isHookDetected() -> Bool {
        if let cached = HookDetectionCache.result {
            return cached
        }
        let detected = detectHookingFrameworks()
        HookDetectionCache.result = detected
        return detected
    }

    /**
     * Aggregated hook-framework scan invoked once by `isHookDetected()`.
     * Each individual check is intentionally narrow so that a single
     * positive signal is sufficient to flag the process.
     */
    private func detectHookingFrameworks() -> Bool {
        if isFridaDetected() {
            return true
        }
        if isSubstrateDetected() {
            return true
        }
        if isCycriptDetected() {
            return true
        }
        if hasKnownHookArtifacts() {
            return true
        }
        return false
    }

    /**
     * Detects Frida via known agent artifacts and loaded dylibs.
     * Matches only specific Frida module names rather than a generic
     * "gadget" substring, which previously caused false positives on
     * non-instrumented devices.
     *
     * @return true if Frida is detected, false otherwise
     */
    private func isFridaDetected() -> Bool {
        let fridaSignatures = ["frida-agent", "frida-gadget", "libfrida"]

        let imageCount = _dyld_image_count()
        for i in 0..<imageCount {
            guard let name = _dyld_get_image_name(i) else {
                continue
            }
            let path = String(cString: name).lowercased()
            for signature in fridaSignatures {
                if path.contains(signature) {
                    return true
                }
            }
        }

        let fridaFiles = [
            "/usr/lib/frida/frida-agent.dylib",
            "/Library/MobileSubstrate/DynamicLibraries/frida.dylib",
            "/usr/lib/libfrida-gadget.dylib"
        ]

        return fridaFiles.contains { FileManager.default.fileExists(atPath: $0) }
    }

    /**
     * Detects Cydia Substrate / Substitute loaders by checking the
     * dyld image list for their well-known module names.
     *
     * @return true if Substrate/Substitute is detected, false otherwise
     */
    private func isSubstrateDetected() -> Bool {
        let signatures = ["mobilesubstrate", "substrateloader", "libsubstitute"]

        let imageCount = _dyld_image_count()
        for i in 0..<imageCount {
            guard let name = _dyld_get_image_name(i) else {
                continue
            }
            let path = String(cString: name).lowercased()
            for signature in signatures {
                if path.contains(signature) {
                    return true
                }
            }
        }

        return false
    }

    /**
     * Detects Cycript by checking the dyld image list for its
     * well-known dylib name.
     *
     * @return true if Cycript is detected, false otherwise
     */
    private func isCycriptDetected() -> Bool {
        let imageCount = _dyld_image_count()
        for i in 0..<imageCount {
            guard let name = _dyld_get_image_name(i) else {
                continue
            }
            let path = String(cString: name).lowercased()
            if path.contains("cycript") {
                return true
            }
        }

        return false
    }

    /**
     * Catch-all scan for known instrumentation artifacts that may not
     * be covered by the framework-specific checks above.
     *
     * Generic substrings such as "hook" or "inject" are intentionally
     * not included: they appear in many benign Apple frameworks,
     * analytics SDKs and test helpers, which previously caused this
     * check to return true on clean, non-jailbroken devices.
     *
     * @return true when a specific hooking artifact is mapped into
     * the process, false otherwise
     */
    private func hasKnownHookArtifacts() -> Bool {
        let suspiciousLibraries: [String] = [
            "frida",
            "cycript",
            "mobilesubstrate",
            "substrateloader",
            "libsubstitute",
            "tweakinject"
        ]

        let imageCount = _dyld_image_count()
        for i in 0..<imageCount {
            guard let name = _dyld_get_image_name(i) else {
                continue
            }
            let lowerPath = String(cString: name).lowercased()
            for signature in suspiciousLibraries {
                if lowerPath.contains(signature) {
                    return true
                }
            }
        }

        return false
    }
}

