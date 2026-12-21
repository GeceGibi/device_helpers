package gece.dev.helpers

import android.annotation.SuppressLint
import android.content.Context
import android.content.pm.ApplicationInfo
import android.content.pm.PackageInfo
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.os.Build
import android.os.Debug
import android.provider.Settings
import android.text.TextUtils
import com.scottyab.rootbeer.RootBeer
import io.flutter.plugin.common.MethodChannel
import java.io.BufferedReader
import java.io.File
import java.io.InputStreamReader

/**
 * DeviceInfo - Device information provider for Android
 * 
 * Collects comprehensive device information including:
 * - App version and build information
 * - Device hardware and software details
 * - Emulator detection
 * - Root detection
 * - Manufacturer and OS specific checks
 * - Device type detection (tablet, TV, etc.)
 */
class DeviceInfo(private val context: Context) {

    /** Emulator detection utility */
    private val checkEmulator = CheckEmulator()

    /** Package manager for app information */
    private val packageManager = context.packageManager

    /** RootBeer is process-local; reuse across [getInfo] calls. */
    private val rootBeer by lazy { RootBeer(context) }

    /**
     * Memoized hook-detection result. Underlying scans (filesystem checks
     * and `/proc/self/maps` parsing) inspect state that does not change
     * during the process lifetime, so the result is cached after the
     * first call to avoid repeated work on every device-info request.
     */
    private val hookDetectionResult: Boolean by lazy { detectHookingFrameworks() }

    /**
     * Retrieves comprehensive device information
     * Builds a map containing all device and app related information
     * 
     * @param result Flutter result callback to return the device info
     */
    fun info(result: MethodChannel.Result) {
        try {
            val deviceInfo = buildDeviceInfo()
            result.success(deviceInfo)
        } catch (error: Exception) {
            result.error(
                "DEVICE_INFO",
                "Cannot get device info: ${error.message}",
                error.stackTraceToString()
            )
        }
    }

    /**
     * Builds a comprehensive device information map
     * Contains app details, device hardware info, and various system checks
     * 
     * @return Map containing all device information
     */
    private fun buildDeviceInfo(): Map<String, Any?> {
        val appInfo = context.applicationInfo
        val packageInfo = packageInfoOrNull(context.packageName)

        return mapOf(
            "appVersion" to (packageInfo?.versionName ?: ""),
            "appBuild" to (packageInfo?.let { getVersionCode(it) } ?: ""),
            "appName" to appInfo.loadLabel(packageManager).toString(),
            "appBundle" to context.packageName,
            "uuid" to getDeviceId(),
            "os" to "android",
            "osVersion" to Build.VERSION.RELEASE,
            "sdkVersion" to Build.VERSION.SDK_INT.toString(),
            "manufacturer" to Build.MANUFACTURER,
            "brand" to Build.BRAND,
            "model" to Build.MODEL,
            "isMiui" to isMiui(),
            "isTablet" to isTablet(),
            "isGms" to isGmsAvailable(),
            "isHms" to isHmsAvailable(),
            "isHmos" to isHmos(),
            "isTv" to isTv(),
            "isEmulator" to checkEmulator.isEmulator(),
            "isDeveloperModeEnabled" to isDeveloperModeEnabled(),
            "isRooted" to isRooted(),
            "isDebugMode" to isDebugMode(),
            "isUsbDebuggingEnabled" to isUsbDebuggingEnabled(),
            "isDebuggerAttached" to isDebuggerAttached(),
            "isHookDetected" to isHookDetected()
        )
    }

    /**
     * Checks if developer mode is enabled on the device
     * Also checks for development settings enabled flag
     * Includes MIUI-specific fallbacks for Xiaomi devices
     * 
     * @return true if developer mode is enabled, false otherwise
     */
    private fun isDeveloperModeEnabled(): Boolean {
        return try {
            // Check if USB debugging is enabled
            val adbEnabled = Settings.Global.getInt(
                context.contentResolver, Settings.Global.ADB_ENABLED, 0
            ) != 0
            
            // Check if development settings are enabled (Global namespace)
            @Suppress("DEPRECATION")
            val devSettingsEnabled = Settings.Global.getInt(
                context.contentResolver, Settings.Global.DEVELOPMENT_SETTINGS_ENABLED, 0
            ) != 0
            
            // Some devices store in Secure namespace instead
            val devSettingsSecure = try {
                Settings.Secure.getInt(
                    context.contentResolver, "development_settings_enabled", 0
                ) != 0
            } catch (e: Exception) { false }
            
            // MIUI specific: Check via system property ("1" / "true" only; MIUI
            // retains "0" / "false" after the user disables developer options).
            val miuiDevEnabled = if (isMiui()) {
                val prop = SystemProperties.get("persist.sys.development_options")?.trim()
                prop == "1" || prop.equals("true", ignoreCase = true)
            } else false
            
            adbEnabled || devSettingsEnabled || devSettingsSecure || miuiDevEnabled
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Comprehensive root detection
     * Uses multiple methods to detect if the device is rooted:
     * - RootBeer library detection
     * - Build tags check for test-keys
     * - Common root binary paths
     * - Runtime execution test
     * 
     * @return true if device is rooted, false otherwise
     */
    private fun isRooted(): Boolean {
        if (rootBeer.isRooted) return true

        // Check build tags for non-release keys (custom ROMs / userdebug builds)
        val buildTags = Build.TAGS
        if (buildTags != null &&
            (buildTags.contains("test-keys") || buildTags.contains("dev-keys"))
        ) {
            return true
        }

        // Read-only boot property: always "0" on CTS-certified retail devices,
        // "1" on userdebug/eng ROMs and unlocked debuggable boot images.
        if (SystemProperties.get("ro.debuggable") == "1") {
            return true
        }

        // Check common root & root-manager binary paths
        val paths = arrayOf(
            "/system/app/Superuser.apk",
            "/sbin/su",
            "/sbin/.magisk",
            "/system/bin/su",
            "/system/xbin/su",
            "/data/local/xbin/su",
            "/data/local/bin/su",
            "/system/sd/xbin/su",
            "/system/bin/failsafe/su",
            "/data/local/su",
            "/su/bin/su",
            "/data/local/tmp/su",
            "/system/xbin/daemonsu",
            "/data/adb/magisk",
            "/data/adb/ksu",
            "/data/adb/ap"
        )
        for (path in paths) {
            if (File(path).exists()) return true
        }

        val whichCommands = listOf(
            arrayOf("which", "su"),
            arrayOf("/system/bin/which", "su"),
            arrayOf("/system/xbin/which", "su")
        )

        for (cmd in whichCommands) {
            var process: Process? = null
            try {
                process = Runtime.getRuntime().exec(cmd)
                val hasOutput = BufferedReader(InputStreamReader(process.inputStream)).use { reader ->
                    reader.readLine() != null
                }
                if (hasOutput) return true
            } catch (_: Exception) {
            } finally {
                process?.destroy()
            }
        }

        return false
    }

    /**
     * Checks if the device is running MIUI (Xiaomi's custom Android ROM)
     * Uses system properties to detect MIUI
     * 
     * @return true if device is running MIUI, false otherwise
     */
    private fun isMiui(): Boolean =
        !TextUtils.isEmpty(SystemProperties.get("ro.miui.ui.version.name"))

    /**
     * Checks if the device is running HarmonyOS (Huawei's operating system)
     * Attempts to load HarmonyOS specific classes
     * 
     * @return true if device is running HarmonyOS, false otherwise
     */
    fun isHmos(): Boolean = try {
        Class.forName("ohos.app.Application")
        true
    } catch (e: Exception) {
        false
    }

    /**
     * Checks if the device is a TV
     * Uses package manager features to detect TV capabilities
     * 
     * @return true if device is a TV, false otherwise
     */
    private fun isTv(): Boolean = packageManager.run {
        hasSystemFeature(PackageManager.FEATURE_TELEVISION) ||
                hasSystemFeature(PackageManager.FEATURE_LEANBACK)
    }

    /**
     * Gets the unique device identifier
     * Uses Android ID as the device identifier
     * 
     * @return Device ID string or empty string if not available
     */
    @SuppressLint("HardwareIds")
    private fun getDeviceId(): String =
        Settings.Secure.getString(context.contentResolver, Settings.Secure.ANDROID_ID) ?: ""

    /**
     * Checks if Google Mobile Services (GMS) are available
     * Uses multiple fallback methods for maximum compatibility:
     * 1. Try reflection-based GoogleApiAvailability check (most accurate)
     * 2. Fall back to package manager check (for edge cases)
     * 
     * @return true if GMS is available and functional, false otherwise
     */
    private fun isGmsAvailable(): Boolean {
        // Method 1: Try GoogleApiAvailability via reflection (preferred)
        try {
            val googleApiAvailability = Class.forName("com.google.android.gms.common.GoogleApiAvailability")
            val instanceMethod = googleApiAvailability.getMethod("getInstance")
            val instance = instanceMethod.invoke(null)
            
            val isAvailableMethod = googleApiAvailability.getMethod(
                "isGooglePlayServicesAvailable",
                Context::class.java
            )
            val result = isAvailableMethod.invoke(instance, context) as Int
            
            // ConnectionResult codes:
            // SUCCESS = 0
            // SERVICE_VERSION_UPDATE_REQUIRED = 2 (works but needs update)
            // SERVICE_UPDATING = 18 (currently updating, may work)
            // Accept these as available for Honor and similar devices
            return when (result) {
                0, 2, 18 -> true  // SUCCESS, UPDATE_REQUIRED, or UPDATING
                else -> false
            }
        } catch (e: Exception) {
            // GoogleApiAvailability class not found or method failed
        }
        
        // Method 2: Fallback to package check (less accurate but works without API)
        return try {
            val packageInfo = packageInfoOrNull("com.google.android.gms") ?: return false
            val appInfo = packageInfo.applicationInfo
            appInfo?.enabled ?: true
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Checks if Huawei Mobile Services (HMS) are available
     * Uses multiple fallback methods for maximum compatibility:
     * 1. Try reflection-based HuaweiApiAvailability check (most accurate)
     * 2. Fall back to package manager check (for edge cases)
     * 
     * @return true if HMS is available and functional, false otherwise
     */
    private fun isHmsAvailable(): Boolean {
        // Method 1: Try HuaweiApiAvailability via reflection (preferred)
        try {
            val huaweiApiAvailability = Class.forName("com.huawei.hms.api.HuaweiApiAvailability")
            val instanceMethod = huaweiApiAvailability.getMethod("getInstance")
            val instance = instanceMethod.invoke(null)
            
            val isAvailableMethod = huaweiApiAvailability.getMethod(
                "isHuaweiMobileServicesAvailable",
                Context::class.java
            )
            val result = isAvailableMethod.invoke(instance, context) as Int
            
            // ConnectionResult.SUCCESS = 0
            return result == 0
        } catch (e: Exception) {
            // HuaweiApiAvailability class not found or method failed
        }
        
        // Method 2: Fallback to package check (less accurate but works without API)
        return try {
            val packageInfo = packageInfoOrNull("com.huawei.hms") ?: return false
            packageInfo.applicationInfo?.enabled == true
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Checks if the device is a tablet
     * Uses screen configuration to determine if device is a tablet
     * 
     * @return true if device is a tablet, false otherwise
     */
    private fun isTablet(): Boolean {
        val screenConfig = context.resources.configuration
        return screenConfig.smallestScreenWidthDp.takeIf { it != Configuration.SMALLEST_SCREEN_WIDTH_DP_UNDEFINED }
            ?.let { it >= 600 } ?: false
    }

    /**
     * Gets the version code of the app
     * Handles different version code types based on Android API level
     * 
     * @param info Package info containing version information
     * @return Version code as string
     */
    private fun getVersionCode(info: PackageInfo): String =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            info.longVersionCode.toString()
        } else {
            @Suppress("DEPRECATION") info.versionCode.toString()
        }

    @Suppress("DEPRECATION")
    private fun packageInfoOrNull(packageName: String): PackageInfo? {
        return try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                packageManager.getPackageInfo(
                    packageName,
                    PackageManager.PackageInfoFlags.of(0)
                )
            } else {
                packageManager.getPackageInfo(packageName, 0)
            }
        } catch (_: Exception) {
            null
        }
    }

    /**
     * Checks if the app is running in debug mode
     * Detects if the app was built with debug flag enabled
     * 
     * @return true if app is in debug mode, false otherwise
     */
    private fun isDebugMode(): Boolean {
        return try {
            // Check 1: ApplicationInfo flag (most reliable)
            val isDebuggable = (context.applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE) != 0
            
            // Check 2: BuildConfig.DEBUG via reflection
            val buildConfigDebug = try {
                val buildConfigClass = Class.forName("${context.packageName}.BuildConfig")
                val debugField = buildConfigClass.getField("DEBUG")
                debugField.getBoolean(null)
            } catch (e: Exception) {
                false
            }
            
            // Check 3: Debugger attached
            val debuggerAttached = isDebuggerAttached()
            
            isDebuggable || buildConfigDebug || debuggerAttached
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Checks if USB debugging is enabled on the device
     * Uses system settings to determine USB debugging status
     * 
     * @return true if USB debugging is enabled, false otherwise
     */
    private fun isUsbDebuggingEnabled(): Boolean {
        return try {
            Settings.Global.getInt(
                context.contentResolver, Settings.Global.ADB_ENABLED, 0
            ) != 0
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Checks if a debugger is currently attached to the process
     * Detects if the app is being debugged at runtime
     * 
     * @return true if debugger is attached, false otherwise
     */
    private fun isDebuggerAttached(): Boolean {
        return try {
            Debug.isDebuggerConnected()
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Returns true when a known runtime instrumentation framework
     * (Xposed, Frida, Substrate, Cycript) is detected on the device.
     * The result is memoized after the first call.
     *
     * @return true if any hooking framework is detected, false otherwise
     */
    private fun isHookDetected(): Boolean {
        return hookDetectionResult
    }

    /**
     * Aggregated hook-framework scan invoked once by [hookDetectionResult].
     * Each individual check is intentionally narrow so that a single
     * positive signal is sufficient to flag the process.
     */
    private fun detectHookingFrameworks(): Boolean {
        if (isXposedDetected()) {
            return true
        }
        if (isFridaDetected()) {
            return true
        }
        if (isSubstrateDetected()) {
            return true
        }
        if (hasKnownHookArtifacts()) {
            return true
        }
        return false
    }

    /**
     * Detects Xposed and its forks (EdXposed, LSPosed) via class
     * presence, on-disk artifacts and system properties.
     *
     * @return true if Xposed-family framework is detected, false otherwise
     */
    private fun isXposedDetected(): Boolean {
        val xposedClasses = arrayOf(
            "de.robv.android.xposed.XposedBridge",
            "de.robv.android.xposed.XposedHelpers",
            "de.robv.android.xposed.XposedInit"
        )

        for (className in xposedClasses) {
            try {
                Class.forName(className)
                return true
            } catch (e: ClassNotFoundException) {
                // Class not present on this runtime; continue with next signature.
            }
        }

        val xposedFiles = arrayOf(
            "/system/framework/XposedBridge.jar",
            "/data/data/de.robv.android.xposed.installer",
            "/system/bin/app_process32_xposed",
            "/system/bin/app_process64_xposed"
        )

        for (filePath in xposedFiles) {
            if (File(filePath).exists()) {
                return true
            }
        }

        val xposedProps = arrayOf(
            "ro.xposed.version",
            "xposed.prop"
        )

        for (prop in xposedProps) {
            if (!TextUtils.isEmpty(SystemProperties.get(prop))) {
                return true
            }
        }

        return false
    }

    /**
     * Detects Frida via known agent artifacts and loaded modules.
     *
     * The legacy `ps` invocation has been intentionally removed: on
     * Android 8+ non-system apps cannot enumerate other processes,
     * which yields false negatives while still paying the cost of a
     * fork+exec on every check.
     *
     * @return true if Frida is detected, false otherwise
     */
    private fun isFridaDetected(): Boolean {
        val fridaFiles = arrayOf(
            "/data/local/tmp/frida-server",
            "/data/local/tmp/re.frida.server",
            "/sdcard/frida-server"
        )

        for (filePath in fridaFiles) {
            if (File(filePath).exists()) {
                return true
            }
        }

        val fridaSignatures = listOf(
            "frida-agent",
            "frida-gadget",
            "libfrida",
            "re.frida"
        )

        return mapsContainsAny(fridaSignatures)
    }

    /**
     * Detects Cydia Substrate / Substitute by checking for known
     * artifacts on disk and in the process memory map.
     *
     * @return true if Substrate/Substitute is detected, false otherwise
     */
    private fun isSubstrateDetected(): Boolean {
        val substrateFiles = arrayOf(
            "/data/lib/substrate",
            "/data/lib/substrate.so"
        )

        for (filePath in substrateFiles) {
            if (File(filePath).exists()) {
                return true
            }
        }

        return mapsContainsAny(listOf("libsubstrate", "libsubstitute"))
    }

    /**
     * Scans `/proc/self/maps` for module names that uniquely identify
     * known instrumentation frameworks. Generic substrings such as
     * "hook" or "inject" are intentionally avoided: they appear in
     * many benign system and third-party libraries (e.g. accessibility,
     * analytics, testing) and produce false positives on stock devices.
     *
     * @return true when a specific hooking artifact is mapped into the
     * current process, false otherwise
     */
    private fun hasKnownHookArtifacts(): Boolean {
        val signatures = listOf(
            "libsubstrate",
            "libsubstitute",
            "libxposed",
            "libcycript",
            "frida-agent",
            "frida-gadget",
            "libfrida",
            "zygisk",
            "kernelsu"
        )
        return mapsContainsAny(signatures)
    }

    /**
     * Reads `/proc/self/maps` line by line and returns true when any
     * line contains any of the provided case-insensitive signatures.
     * Returns false if the file cannot be read for any reason.
     */
    private fun mapsContainsAny(signatures: List<String>): Boolean {
        val mapsFile = File("/proc/self/maps")
        if (!mapsFile.exists()) {
            return false
        }

        return try {
            mapsFile.bufferedReader().use { reader ->
                reader.lineSequence().any { line ->
                    val lower = line.lowercase()
                    signatures.any { sig -> lower.contains(sig) }
                }
            }
        } catch (e: Exception) {
            false
        }
    }
}