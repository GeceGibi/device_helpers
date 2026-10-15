import 'package:device_helpers/device_helpers_method_channel.dart';
import 'package:device_helpers/models.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final platform = MethodChannelHelpers();
  const channel = MethodChannel('gece.dev/helpers');

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('getInfo parses native payload', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          expect(call.method, 'getInfo');
          return <String, dynamic>{
            'manufacturer': 'Samsung',
            'os': 'android',
            'osVersion': '16',
            'sdkVersion': '36',
            'isGms': true,
          };
        });

    final info = await platform.getInfo();
    expect(info.manufacturer, 'Samsung');
    expect(info.os, 'android');
    expect(info.osVersion, '16');
    expect(info.sdkVersion, '36');
    expect(info.isGms, isTrue);
    expect(info.isHms, isFalse);
  });

  test('getInfo throws when payload is null', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (_) async => null);

    expect(platform.getInfo, throwsA(isA<DeviceInfoException>()));
  });

  test('getInfo wraps PlatformException', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          throw PlatformException(code: 'DEVICE_INFO', message: 'native fail');
        });

    expect(
      platform.getInfo,
      throwsA(
        isA<DeviceInfoException>().having(
          (e) => e.cause,
          'cause',
          'native fail',
        ),
      ),
    );
  });

  test('requestTrackingAuthorization maps status codes', () async {
    Future<TrackingRequestStatus> statusFor(int code) async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (_) async => code);
      return await platform.requestTrackingAuthorization();
    }

    expect(await statusFor(0), TrackingRequestStatus.notDetermined);
    expect(await statusFor(1), TrackingRequestStatus.restricted);
    expect(await statusFor(2), TrackingRequestStatus.denied);
    expect(await statusFor(3), TrackingRequestStatus.authorized);
    expect(await statusFor(4), TrackingRequestStatus.notSupported);
    expect(await statusFor(99), TrackingRequestStatus.notDetermined);
  });

  test('badgeUpdateRequest defaults false on null', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (_) async => null);

    expect(await platform.badgeUpdateRequest(), isFalse);
  });

  test('badgeUpdate completes when native replies', () async {
    var called = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          expect(call.method, 'badgeUpdate');
          expect(call.arguments, 3);
          called = true;
          return null;
        });

    await platform.badgeUpdate(3);
    expect(called, isTrue);
  });

  test('openAppSettings wraps platform errors', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          throw PlatformException(
            code: 'UNAVAILABLE',
            message: 'Activity is not attached.',
          );
        });

    expect(
      platform.openAppSettings,
      throwsA(
        isA<DeviceInfoException>().having(
          (e) => e.cause,
          'cause',
          'Activity is not attached.',
        ),
      ),
    );
  });
}
