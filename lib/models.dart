import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.g.dart';
part 'models.freezed.dart';

/// Device information model
@freezed
abstract class DeviceInfo with _$DeviceInfo {
  /// Creates a new DeviceInfo instance with device information
  /// All parameters have default values for optional usage
  factory({
    /// Device manufacturer (Apple, Samsung, etc.)
    @Default('') String manufacturer,

    /// Device brand (iPhone, Galaxy, etc.)
    @Default('') String brand,

    /// Device model name
    @Default('') String model,

    /// Unique device identifier
    @Default('') String uuid,

    /// App version
    @Default('') String appVersion,

    /// App bundle identifier
    @Default('') String appBundle,

    /// App build number
    @Default('') String appBuild,

    /// App display name
    @Default('') String appName,

    /// Operating system name
    @Default('') String os,

    /// Operating system version (for example `16` or `18.4`)
    @Default('') String osVersion,

    /// Platform SDK / API level (Android API int; iOS version string)
    @Default('') String sdkVersion,

    /// True if running in emulator
    @Default(false) bool isEmulator,

    /// True if device is tablet
    @Default(false) bool isTablet,

    /// True if device has MIUI (Xiaomi)
    @Default(false) bool isMiui,

    /// True if Google Mobile Services available
    @Default(false) bool isGms,

    /// True if Huawei Mobile Services available
    @Default(false) bool isHms,

    /// True if device runs HarmonyOS
    @Default(false) bool isHmos,

    /// True if device is TV
    @Default(false) bool isTv,

    /// True if developer mode enabled
    @Default(false) bool isDeveloperModeEnabled,

    /// True if device is rooted
    @Default(false) bool isRooted,

    /// True if app is running in debug mode
    @Default(false) bool isDebugMode,

    /// True if USB debugging is enabled
    @Default(false) bool isUsbDebuggingEnabled,

    /// True if debugger is attached
    @Default(false) bool isDebuggerAttached,

    /// True if hooking frameworks detected (Xposed, Frida, etc.)
    @Default(false) bool isHookDetected,
  }) = _DeviceInfo;

  const new _();

  /// Creates DeviceInfo from JSON
  factory fromJson(Map<String, Object?> json) =>
      _$DeviceInfoFromJson(json);

  /// Deprecated: Use [isMiui] instead.
  @Deprecated('Use isMiui instead')
  bool get isMIUI => isMiui;

  /// Deprecated: Use [isGms] instead.
  @Deprecated('Use isGms instead')
  bool get isGMS => isGms;

  /// Deprecated: Use [isHms] instead.
  @Deprecated('Use isHms instead')
  bool get isHMS => isHms;

  /// Deprecated: Use [isHmos] instead.
  @Deprecated('Use isHmos instead')
  bool get isHMOS => isHmos;

  /// Deprecated: Use [isTv] instead.
  @Deprecated('Use isTv instead')
  bool get isTV => isTv;
}

/// Exception thrown when a device helpers platform call fails.
class DeviceInfoException implements Exception {
  /// Creates an exception describing [cause].
  const new(this.cause);

  /// Human-readable failure reason.
  final String cause;

  @override
  String toString() => 'DeviceInfoException: $cause';
}

/// Tracking authorization status
enum TrackingRequestStatus {
  /// User hasn't made choice yet
  notDetermined,

  /// User is restricted
  restricted,

  /// User denied request
  denied,

  /// User authorized request
  authorized,

  /// Tracking not supported
  notSupported,
}
