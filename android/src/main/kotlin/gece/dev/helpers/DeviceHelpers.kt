package gece.dev.helpers

import android.content.Context
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext


/**
 * DeviceHelpers - Flutter plugin for device information and utilities
 *
 * Main plugin class that handles method calls from Flutter side and coordinates
 * between different device information providers and utilities.
 */
class DeviceHelpers : FlutterPlugin, MethodCallHandler, ActivityAware {

    private lateinit var channel: MethodChannel
    private lateinit var idfa: Idfa
    private lateinit var device: DeviceInfo
    private lateinit var context: Context
    private var routing: Routing? = null

    /**
     * Recreated on each [onAttachedToEngine] so hot restart / engine reuse
     * cannot reuse a cancelled scope.
     */
    private var coroutineScope =
        CoroutineScope(Dispatchers.Main.immediate + SupervisorJob())

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        coroutineScope = CoroutineScope(Dispatchers.Main.immediate + SupervisorJob())
        context = flutterPluginBinding.applicationContext
        idfa = Idfa(context)
        device = DeviceInfo(context)
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "gece.dev/helpers")
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        coroutineScope.cancel()
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        routing = Routing(binding.activity)
    }

    override fun onDetachedFromActivityForConfigChanges() {
        routing = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        routing = Routing(binding.activity)
    }

    override fun onDetachedFromActivity() {
        routing = null
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "getIdfa" -> {
                coroutineScope.launch {
                    idfa.getId(result)
                }
            }

            "requestTrackingAuthorization" -> requestTrackingAuthorization(result)
            "appSettings" -> openAppSettings(result)
            "appNotificationSettings" -> openAppNotificationSettings(result)
            "updateBadgeRequest" -> result.success(false)
            "badgeUpdate" -> updateBadge(call.arguments as? Int ?: 0, result)
            "getInfo" -> {
                coroutineScope.launch {
                    try {
                        val deviceInfo = withContext(Dispatchers.IO) {
                            device.collectDeviceInfo()
                        }
                        result.success(deviceInfo)
                    } catch (error: Exception) {
                        result.error(
                            "DEVICE_INFO",
                            "Cannot get device info: ${error.message}",
                            error.stackTraceToString()
                        )
                    }
                }
            }
            else -> result.notImplemented()
        }
    }

    private fun requestTrackingAuthorization(result: Result) {
        result.success(4)
    }

    private fun openAppSettings(result: Result) {
        try {
            routing?.openAppSettings(result) ?: result.error(
                "UNAVAILABLE",
                "Activity is not attached. Cannot open settings.",
                null
            )
        } catch (e: Exception) {
            result.error(
                "SETTINGS_ERROR",
                "Failed to open app settings: ${e.message}",
                e.stackTraceToString()
            )
        }
    }

    private fun openAppNotificationSettings(result: Result) {
        try {
            routing?.openAppNotificationSettings(result) ?: result.error(
                "UNAVAILABLE",
                "Activity is not attached. Cannot open notification settings.",
                null
            )
        } catch (e: Exception) {
            result.error(
                "SETTINGS_ERROR",
                "Failed to open notification settings: ${e.message}",
                e.stackTraceToString()
            )
        }
    }

    private fun updateBadge(count: Int, result: Result) {
        if (count < 0) {
            result.error(
                "INVALID_ARGUMENT",
                "Badge count must be non-negative",
                null
            )
            return
        }
        // Android has no first-party launcher badge API. Complete the
        // Dart Future so callers do not hang waiting for a reply.
        result.success(null)
    }
}
