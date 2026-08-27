import 'package:device_helpers/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('DeviceInfo.fromJson applies defaults for missing keys', () {
    final info = DeviceInfo.fromJson(const {});

    expect(info.manufacturer, isEmpty);
    expect(info.isGMS, isFalse);
    expect(info.isHookDetected, isFalse);
  });

  test('DeviceInfo round-trips through JSON', () {
    final original = DeviceInfo(
      manufacturer: 'Apple',
      brand: 'iPhone',
      model: 'iPhone17,1',
      os: 'ios',
      osVersion: '18.4',
      sdkVersion: '18.4',
      isDebugMode: true,
    );

    final decoded = DeviceInfo.fromJson(original.toJson());
    expect(decoded, original);
  });

  test('DeviceInfoException is immutable and printable', () {
    const error = DeviceInfoException('missing payload');
    expect(error.cause, 'missing payload');
    expect(error.toString(), 'DeviceInfoException: missing payload');
  });
}
