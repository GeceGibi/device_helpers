import 'package:device_helpers/device_helpers_platform_interface.dart';
import 'package:device_helpers/models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// An implementation of [FlutterHelpersPlatform] that uses method channels.
class MethodChannelHelpers extends FlutterHelpersPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('gece.dev/helpers');

  /// Gets device information from the native platform.
  ///
  /// Throws [DeviceInfoException] when the native side returns a
  /// [PlatformException], [MissingPluginException], or a `null` payload.
  @override
  Future<DeviceInfo> getInfo() async {
    final data = await _invokeMap('getInfo');

    if (data == null) {
      throw const DeviceInfoException(
        'Device info channel returned no data.',
      );
    }

    return DeviceInfo.fromJson(data);
  }

  /// Gets the IDFA from the native platform.
  @override
  Future<String?> getIdfa() {
    return _invoke<String>('getIdfa');
  }

  /// Requests tracking authorization from the native platform.
  ///
  /// The native side returns an `int` matching the iOS
  /// `ATTrackingManager.AuthorizationStatus` raw value, or the
  /// extension value `4` (`notSupported`) on platforms without ATT.
  @override
  Future<TrackingRequestStatus> requestTrackingAuthorization() async {
    final status = await _invoke<int>('requestTrackingAuthorization');

    switch (status) {
      case 1:
        return TrackingRequestStatus.restricted;
      case 2:
        return TrackingRequestStatus.denied;
      case 3:
        return TrackingRequestStatus.authorized;
      case 4:
        return TrackingRequestStatus.notSupported;
      case 0:
      default:
        return TrackingRequestStatus.notDetermined;
    }
  }

  /// Updates the app badge count on the native platform.
  @override
  Future<void> badgeUpdate(int value) async {
    await _invoke<void>('badgeUpdate', value);
  }

  /// Requests permission to update badge count on the native platform.
  @override
  Future<bool> badgeUpdateRequest() async {
    final status = await _invoke<bool>('updateBadgeRequest');
    return status ?? false;
  }

  /// Opens the app notification settings on the native platform.
  @override
  Future<void> openAppNotificationSettings() async {
    await _invoke<void>('appNotificationSettings');
  }

  /// Opens the app settings on the native platform.
  @override
  Future<void> openAppSettings() async {
    await _invoke<void>('appSettings');
  }

  Future<T?> _invoke<T>(String method, [dynamic arguments]) async {
    try {
      return await methodChannel.invokeMethod<T>(method, arguments);
    } on PlatformException catch (e) {
      throw DeviceInfoException(
        e.message ?? 'Platform error while calling $method.',
      );
    } on MissingPluginException catch (e) {
      throw DeviceInfoException(
        e.message ?? 'Plugin is not available for $method.',
      );
    }
  }

  Future<Map<String, dynamic>?> _invokeMap(String method) async {
    try {
      return await methodChannel.invokeMapMethod<String, dynamic>(method);
    } on PlatformException catch (e) {
      throw DeviceInfoException(
        e.message ?? 'Platform error while calling $method.',
      );
    } on MissingPluginException catch (e) {
      throw DeviceInfoException(
        e.message ?? 'Plugin is not available for $method.',
      );
    }
  }
}
