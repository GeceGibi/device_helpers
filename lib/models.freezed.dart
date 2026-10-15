// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeviceInfo {

/// Device manufacturer (Apple, Samsung, etc.)
 String get manufacturer;/// Device brand (iPhone, Galaxy, etc.)
 String get brand;/// Device model name
 String get model;/// Unique device identifier
 String get uuid;/// App version
 String get appVersion;/// App bundle identifier
 String get appBundle;/// App build number
 String get appBuild;/// App display name
 String get appName;/// Operating system name
 String get os;/// Operating system version (for example `16` or `18.4`)
 String get osVersion;/// Platform SDK / API level (Android API int; iOS version string)
 String get sdkVersion;/// True if running in emulator
 bool get isEmulator;/// True if device is tablet
 bool get isTablet;/// True if device has MIUI (Xiaomi)
 bool get isMiui;/// True if Google Mobile Services available
 bool get isGms;/// True if Huawei Mobile Services available
 bool get isHms;/// True if device runs HarmonyOS
 bool get isHmos;/// True if device is TV
 bool get isTv;/// True if developer mode enabled
 bool get isDeveloperModeEnabled;/// True if device is rooted
 bool get isRooted;/// True if app is running in debug mode
 bool get isDebugMode;/// True if USB debugging is enabled
 bool get isUsbDebuggingEnabled;/// True if debugger is attached
 bool get isDebuggerAttached;/// True if hooking frameworks detected (Xposed, Frida, etc.)
 bool get isHookDetected;
/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceInfoCopyWith<DeviceInfo> get copyWith => _$DeviceInfoCopyWithImpl<DeviceInfo>(this as DeviceInfo, _$identity);

  /// Serializes this DeviceInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeviceInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceInfo&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&(identical(other.appVersion, _this.appVersion) || other.appVersion == _this.appVersion)&&(identical(other.appBundle, _this.appBundle) || other.appBundle == _this.appBundle)&&(identical(other.appBuild, _this.appBuild) || other.appBuild == _this.appBuild)&&(identical(other.appName, _this.appName) || other.appName == _this.appName)&&(identical(other.os, _this.os) || other.os == _this.os)&&(identical(other.osVersion, _this.osVersion) || other.osVersion == _this.osVersion)&&(identical(other.sdkVersion, _this.sdkVersion) || other.sdkVersion == _this.sdkVersion)&&(identical(other.isEmulator, _this.isEmulator) || other.isEmulator == _this.isEmulator)&&(identical(other.isTablet, _this.isTablet) || other.isTablet == _this.isTablet)&&(identical(other.isMiui, _this.isMiui) || other.isMiui == _this.isMiui)&&(identical(other.isGms, _this.isGms) || other.isGms == _this.isGms)&&(identical(other.isHms, _this.isHms) || other.isHms == _this.isHms)&&(identical(other.isHmos, _this.isHmos) || other.isHmos == _this.isHmos)&&(identical(other.isTv, _this.isTv) || other.isTv == _this.isTv)&&(identical(other.isDeveloperModeEnabled, _this.isDeveloperModeEnabled) || other.isDeveloperModeEnabled == _this.isDeveloperModeEnabled)&&(identical(other.isRooted, _this.isRooted) || other.isRooted == _this.isRooted)&&(identical(other.isDebugMode, _this.isDebugMode) || other.isDebugMode == _this.isDebugMode)&&(identical(other.isUsbDebuggingEnabled, _this.isUsbDebuggingEnabled) || other.isUsbDebuggingEnabled == _this.isUsbDebuggingEnabled)&&(identical(other.isDebuggerAttached, _this.isDebuggerAttached) || other.isDebuggerAttached == _this.isDebuggerAttached)&&(identical(other.isHookDetected, _this.isHookDetected) || other.isHookDetected == _this.isHookDetected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeviceInfo;
  return Object.hashAll([runtimeType,_this.manufacturer,_this.brand,_this.model,_this.uuid,_this.appVersion,_this.appBundle,_this.appBuild,_this.appName,_this.os,_this.osVersion,_this.sdkVersion,_this.isEmulator,_this.isTablet,_this.isMiui,_this.isGms,_this.isHms,_this.isHmos,_this.isTv,_this.isDeveloperModeEnabled,_this.isRooted,_this.isDebugMode,_this.isUsbDebuggingEnabled,_this.isDebuggerAttached,_this.isHookDetected]);
}

@override
String toString() {
  final _this = this as DeviceInfo;
  return 'DeviceInfo(manufacturer: ${_this.manufacturer}, brand: ${_this.brand}, model: ${_this.model}, uuid: ${_this.uuid}, appVersion: ${_this.appVersion}, appBundle: ${_this.appBundle}, appBuild: ${_this.appBuild}, appName: ${_this.appName}, os: ${_this.os}, osVersion: ${_this.osVersion}, sdkVersion: ${_this.sdkVersion}, isEmulator: ${_this.isEmulator}, isTablet: ${_this.isTablet}, isMiui: ${_this.isMiui}, isGms: ${_this.isGms}, isHms: ${_this.isHms}, isHmos: ${_this.isHmos}, isTv: ${_this.isTv}, isDeveloperModeEnabled: ${_this.isDeveloperModeEnabled}, isRooted: ${_this.isRooted}, isDebugMode: ${_this.isDebugMode}, isUsbDebuggingEnabled: ${_this.isUsbDebuggingEnabled}, isDebuggerAttached: ${_this.isDebuggerAttached}, isHookDetected: ${_this.isHookDetected})';
}


}

/// @nodoc
abstract mixin class $DeviceInfoCopyWith<$Res>  {
  factory $DeviceInfoCopyWith(DeviceInfo value, $Res Function(DeviceInfo) _then) = _$DeviceInfoCopyWithImpl;
@useResult
$Res call({
 String manufacturer, String brand, String model, String uuid, String appVersion, String appBundle, String appBuild, String appName, String os, String osVersion, String sdkVersion, bool isEmulator, bool isTablet, bool isMiui, bool isGms, bool isHms, bool isHmos, bool isTv, bool isDeveloperModeEnabled, bool isRooted, bool isDebugMode, bool isUsbDebuggingEnabled, bool isDebuggerAttached, bool isHookDetected
});




}
/// @nodoc
class _$DeviceInfoCopyWithImpl<$Res>
    implements $DeviceInfoCopyWith<$Res> {
  _$DeviceInfoCopyWithImpl(this._self, this._then);

  final DeviceInfo _self;
  final $Res Function(DeviceInfo) _then;

/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? manufacturer = null,Object? brand = null,Object? model = null,Object? uuid = null,Object? appVersion = null,Object? appBundle = null,Object? appBuild = null,Object? appName = null,Object? os = null,Object? osVersion = null,Object? sdkVersion = null,Object? isEmulator = null,Object? isTablet = null,Object? isMiui = null,Object? isGms = null,Object? isHms = null,Object? isHmos = null,Object? isTv = null,Object? isDeveloperModeEnabled = null,Object? isRooted = null,Object? isDebugMode = null,Object? isUsbDebuggingEnabled = null,Object? isDebuggerAttached = null,Object? isHookDetected = null,}) {
  return _then(DeviceInfo(
manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,appBundle: null == appBundle ? _self.appBundle : appBundle // ignore: cast_nullable_to_non_nullable
as String,appBuild: null == appBuild ? _self.appBuild : appBuild // ignore: cast_nullable_to_non_nullable
as String,appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,os: null == os ? _self.os : os // ignore: cast_nullable_to_non_nullable
as String,osVersion: null == osVersion ? _self.osVersion : osVersion // ignore: cast_nullable_to_non_nullable
as String,sdkVersion: null == sdkVersion ? _self.sdkVersion : sdkVersion // ignore: cast_nullable_to_non_nullable
as String,isEmulator: null == isEmulator ? _self.isEmulator : isEmulator // ignore: cast_nullable_to_non_nullable
as bool,isTablet: null == isTablet ? _self.isTablet : isTablet // ignore: cast_nullable_to_non_nullable
as bool,isMiui: null == isMiui ? _self.isMiui : isMiui // ignore: cast_nullable_to_non_nullable
as bool,isGms: null == isGms ? _self.isGms : isGms // ignore: cast_nullable_to_non_nullable
as bool,isHms: null == isHms ? _self.isHms : isHms // ignore: cast_nullable_to_non_nullable
as bool,isHmos: null == isHmos ? _self.isHmos : isHmos // ignore: cast_nullable_to_non_nullable
as bool,isTv: null == isTv ? _self.isTv : isTv // ignore: cast_nullable_to_non_nullable
as bool,isDeveloperModeEnabled: null == isDeveloperModeEnabled ? _self.isDeveloperModeEnabled : isDeveloperModeEnabled // ignore: cast_nullable_to_non_nullable
as bool,isRooted: null == isRooted ? _self.isRooted : isRooted // ignore: cast_nullable_to_non_nullable
as bool,isDebugMode: null == isDebugMode ? _self.isDebugMode : isDebugMode // ignore: cast_nullable_to_non_nullable
as bool,isUsbDebuggingEnabled: null == isUsbDebuggingEnabled ? _self.isUsbDebuggingEnabled : isUsbDebuggingEnabled // ignore: cast_nullable_to_non_nullable
as bool,isDebuggerAttached: null == isDebuggerAttached ? _self.isDebuggerAttached : isDebuggerAttached // ignore: cast_nullable_to_non_nullable
as bool,isHookDetected: null == isHookDetected ? _self.isHookDetected : isHookDetected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceInfo].
extension DeviceInfoPatterns on DeviceInfo {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceInfo value)  $default,){
final _that = this;
switch (_that) {
case _DeviceInfo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceInfo value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String manufacturer,  String brand,  String model,  String uuid,  String appVersion,  String appBundle,  String appBuild,  String appName,  String os,  String osVersion,  String sdkVersion,  bool isEmulator,  bool isTablet,  bool isMiui,  bool isGms,  bool isHms,  bool isHmos,  bool isTv,  bool isDeveloperModeEnabled,  bool isRooted,  bool isDebugMode,  bool isUsbDebuggingEnabled,  bool isDebuggerAttached,  bool isHookDetected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that.manufacturer,_that.brand,_that.model,_that.uuid,_that.appVersion,_that.appBundle,_that.appBuild,_that.appName,_that.os,_that.osVersion,_that.sdkVersion,_that.isEmulator,_that.isTablet,_that.isMiui,_that.isGms,_that.isHms,_that.isHmos,_that.isTv,_that.isDeveloperModeEnabled,_that.isRooted,_that.isDebugMode,_that.isUsbDebuggingEnabled,_that.isDebuggerAttached,_that.isHookDetected);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String manufacturer,  String brand,  String model,  String uuid,  String appVersion,  String appBundle,  String appBuild,  String appName,  String os,  String osVersion,  String sdkVersion,  bool isEmulator,  bool isTablet,  bool isMiui,  bool isGms,  bool isHms,  bool isHmos,  bool isTv,  bool isDeveloperModeEnabled,  bool isRooted,  bool isDebugMode,  bool isUsbDebuggingEnabled,  bool isDebuggerAttached,  bool isHookDetected)  $default,) {final _that = this;
switch (_that) {
case _DeviceInfo():
return $default(_that.manufacturer,_that.brand,_that.model,_that.uuid,_that.appVersion,_that.appBundle,_that.appBuild,_that.appName,_that.os,_that.osVersion,_that.sdkVersion,_that.isEmulator,_that.isTablet,_that.isMiui,_that.isGms,_that.isHms,_that.isHmos,_that.isTv,_that.isDeveloperModeEnabled,_that.isRooted,_that.isDebugMode,_that.isUsbDebuggingEnabled,_that.isDebuggerAttached,_that.isHookDetected);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String manufacturer,  String brand,  String model,  String uuid,  String appVersion,  String appBundle,  String appBuild,  String appName,  String os,  String osVersion,  String sdkVersion,  bool isEmulator,  bool isTablet,  bool isMiui,  bool isGms,  bool isHms,  bool isHmos,  bool isTv,  bool isDeveloperModeEnabled,  bool isRooted,  bool isDebugMode,  bool isUsbDebuggingEnabled,  bool isDebuggerAttached,  bool isHookDetected)?  $default,) {final _that = this;
switch (_that) {
case _DeviceInfo() when $default != null:
return $default(_that.manufacturer,_that.brand,_that.model,_that.uuid,_that.appVersion,_that.appBundle,_that.appBuild,_that.appName,_that.os,_that.osVersion,_that.sdkVersion,_that.isEmulator,_that.isTablet,_that.isMiui,_that.isGms,_that.isHms,_that.isHmos,_that.isTv,_that.isDeveloperModeEnabled,_that.isRooted,_that.isDebugMode,_that.isUsbDebuggingEnabled,_that.isDebuggerAttached,_that.isHookDetected);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceInfo extends DeviceInfo {
   _DeviceInfo({this.manufacturer = '', this.brand = '', this.model = '', this.uuid = '', this.appVersion = '', this.appBundle = '', this.appBuild = '', this.appName = '', this.os = '', this.osVersion = '', this.sdkVersion = '', this.isEmulator = false, this.isTablet = false, this.isMiui = false, this.isGms = false, this.isHms = false, this.isHmos = false, this.isTv = false, this.isDeveloperModeEnabled = false, this.isRooted = false, this.isDebugMode = false, this.isUsbDebuggingEnabled = false, this.isDebuggerAttached = false, this.isHookDetected = false}): super._();
  factory _DeviceInfo.fromJson(Map<String, dynamic> json) => _$DeviceInfoFromJson(json);

/// Device manufacturer (Apple, Samsung, etc.)
@override@JsonKey() final  String manufacturer;
/// Device brand (iPhone, Galaxy, etc.)
@override@JsonKey() final  String brand;
/// Device model name
@override@JsonKey() final  String model;
/// Unique device identifier
@override@JsonKey() final  String uuid;
/// App version
@override@JsonKey() final  String appVersion;
/// App bundle identifier
@override@JsonKey() final  String appBundle;
/// App build number
@override@JsonKey() final  String appBuild;
/// App display name
@override@JsonKey() final  String appName;
/// Operating system name
@override@JsonKey() final  String os;
/// Operating system version (for example `16` or `18.4`)
@override@JsonKey() final  String osVersion;
/// Platform SDK / API level (Android API int; iOS version string)
@override@JsonKey() final  String sdkVersion;
/// True if running in emulator
@override@JsonKey() final  bool isEmulator;
/// True if device is tablet
@override@JsonKey() final  bool isTablet;
/// True if device has MIUI (Xiaomi)
@override@JsonKey() final  bool isMiui;
/// True if Google Mobile Services available
@override@JsonKey() final  bool isGms;
/// True if Huawei Mobile Services available
@override@JsonKey() final  bool isHms;
/// True if device runs HarmonyOS
@override@JsonKey() final  bool isHmos;
/// True if device is TV
@override@JsonKey() final  bool isTv;
/// True if developer mode enabled
@override@JsonKey() final  bool isDeveloperModeEnabled;
/// True if device is rooted
@override@JsonKey() final  bool isRooted;
/// True if app is running in debug mode
@override@JsonKey() final  bool isDebugMode;
/// True if USB debugging is enabled
@override@JsonKey() final  bool isUsbDebuggingEnabled;
/// True if debugger is attached
@override@JsonKey() final  bool isDebuggerAttached;
/// True if hooking frameworks detected (Xposed, Frida, etc.)
@override@JsonKey() final  bool isHookDetected;

/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceInfoCopyWith<_DeviceInfo> get copyWith => __$DeviceInfoCopyWithImpl<_DeviceInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceInfo&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.appVersion, appVersion) || other.appVersion == appVersion)&&(identical(other.appBundle, appBundle) || other.appBundle == appBundle)&&(identical(other.appBuild, appBuild) || other.appBuild == appBuild)&&(identical(other.appName, appName) || other.appName == appName)&&(identical(other.os, os) || other.os == os)&&(identical(other.osVersion, osVersion) || other.osVersion == osVersion)&&(identical(other.sdkVersion, sdkVersion) || other.sdkVersion == sdkVersion)&&(identical(other.isEmulator, isEmulator) || other.isEmulator == isEmulator)&&(identical(other.isTablet, isTablet) || other.isTablet == isTablet)&&(identical(other.isMiui, isMiui) || other.isMiui == isMiui)&&(identical(other.isGms, isGms) || other.isGms == isGms)&&(identical(other.isHms, isHms) || other.isHms == isHms)&&(identical(other.isHmos, isHmos) || other.isHmos == isHmos)&&(identical(other.isTv, isTv) || other.isTv == isTv)&&(identical(other.isDeveloperModeEnabled, isDeveloperModeEnabled) || other.isDeveloperModeEnabled == isDeveloperModeEnabled)&&(identical(other.isRooted, isRooted) || other.isRooted == isRooted)&&(identical(other.isDebugMode, isDebugMode) || other.isDebugMode == isDebugMode)&&(identical(other.isUsbDebuggingEnabled, isUsbDebuggingEnabled) || other.isUsbDebuggingEnabled == isUsbDebuggingEnabled)&&(identical(other.isDebuggerAttached, isDebuggerAttached) || other.isDebuggerAttached == isDebuggerAttached)&&(identical(other.isHookDetected, isHookDetected) || other.isHookDetected == isHookDetected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,manufacturer,brand,model,uuid,appVersion,appBundle,appBuild,appName,os,osVersion,sdkVersion,isEmulator,isTablet,isMiui,isGms,isHms,isHmos,isTv,isDeveloperModeEnabled,isRooted,isDebugMode,isUsbDebuggingEnabled,isDebuggerAttached,isHookDetected]);
}

@override
String toString() {
    return 'DeviceInfo(manufacturer: $manufacturer, brand: $brand, model: $model, uuid: $uuid, appVersion: $appVersion, appBundle: $appBundle, appBuild: $appBuild, appName: $appName, os: $os, osVersion: $osVersion, sdkVersion: $sdkVersion, isEmulator: $isEmulator, isTablet: $isTablet, isMiui: $isMiui, isGms: $isGms, isHms: $isHms, isHmos: $isHmos, isTv: $isTv, isDeveloperModeEnabled: $isDeveloperModeEnabled, isRooted: $isRooted, isDebugMode: $isDebugMode, isUsbDebuggingEnabled: $isUsbDebuggingEnabled, isDebuggerAttached: $isDebuggerAttached, isHookDetected: $isHookDetected)';
}


}

/// @nodoc
abstract mixin class _$DeviceInfoCopyWith<$Res> implements $DeviceInfoCopyWith<$Res> {
  factory _$DeviceInfoCopyWith(_DeviceInfo value, $Res Function(_DeviceInfo) _then) = __$DeviceInfoCopyWithImpl;
@override @useResult
$Res call({
 String manufacturer, String brand, String model, String uuid, String appVersion, String appBundle, String appBuild, String appName, String os, String osVersion, String sdkVersion, bool isEmulator, bool isTablet, bool isMiui, bool isGms, bool isHms, bool isHmos, bool isTv, bool isDeveloperModeEnabled, bool isRooted, bool isDebugMode, bool isUsbDebuggingEnabled, bool isDebuggerAttached, bool isHookDetected
});




}
/// @nodoc
class __$DeviceInfoCopyWithImpl<$Res>
    implements _$DeviceInfoCopyWith<$Res> {
  __$DeviceInfoCopyWithImpl(this._self, this._then);

  final _DeviceInfo _self;
  final $Res Function(_DeviceInfo) _then;

/// Create a copy of DeviceInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? manufacturer = null,Object? brand = null,Object? model = null,Object? uuid = null,Object? appVersion = null,Object? appBundle = null,Object? appBuild = null,Object? appName = null,Object? os = null,Object? osVersion = null,Object? sdkVersion = null,Object? isEmulator = null,Object? isTablet = null,Object? isMiui = null,Object? isGms = null,Object? isHms = null,Object? isHmos = null,Object? isTv = null,Object? isDeveloperModeEnabled = null,Object? isRooted = null,Object? isDebugMode = null,Object? isUsbDebuggingEnabled = null,Object? isDebuggerAttached = null,Object? isHookDetected = null,}) {
  return _then(_DeviceInfo(
manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,appBundle: null == appBundle ? _self.appBundle : appBundle // ignore: cast_nullable_to_non_nullable
as String,appBuild: null == appBuild ? _self.appBuild : appBuild // ignore: cast_nullable_to_non_nullable
as String,appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,os: null == os ? _self.os : os // ignore: cast_nullable_to_non_nullable
as String,osVersion: null == osVersion ? _self.osVersion : osVersion // ignore: cast_nullable_to_non_nullable
as String,sdkVersion: null == sdkVersion ? _self.sdkVersion : sdkVersion // ignore: cast_nullable_to_non_nullable
as String,isEmulator: null == isEmulator ? _self.isEmulator : isEmulator // ignore: cast_nullable_to_non_nullable
as bool,isTablet: null == isTablet ? _self.isTablet : isTablet // ignore: cast_nullable_to_non_nullable
as bool,isMiui: null == isMiui ? _self.isMiui : isMiui // ignore: cast_nullable_to_non_nullable
as bool,isGms: null == isGms ? _self.isGms : isGms // ignore: cast_nullable_to_non_nullable
as bool,isHms: null == isHms ? _self.isHms : isHms // ignore: cast_nullable_to_non_nullable
as bool,isHmos: null == isHmos ? _self.isHmos : isHmos // ignore: cast_nullable_to_non_nullable
as bool,isTv: null == isTv ? _self.isTv : isTv // ignore: cast_nullable_to_non_nullable
as bool,isDeveloperModeEnabled: null == isDeveloperModeEnabled ? _self.isDeveloperModeEnabled : isDeveloperModeEnabled // ignore: cast_nullable_to_non_nullable
as bool,isRooted: null == isRooted ? _self.isRooted : isRooted // ignore: cast_nullable_to_non_nullable
as bool,isDebugMode: null == isDebugMode ? _self.isDebugMode : isDebugMode // ignore: cast_nullable_to_non_nullable
as bool,isUsbDebuggingEnabled: null == isUsbDebuggingEnabled ? _self.isUsbDebuggingEnabled : isUsbDebuggingEnabled // ignore: cast_nullable_to_non_nullable
as bool,isDebuggerAttached: null == isDebuggerAttached ? _self.isDebuggerAttached : isDebuggerAttached // ignore: cast_nullable_to_non_nullable
as bool,isHookDetected: null == isHookDetected ? _self.isHookDetected : isHookDetected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
