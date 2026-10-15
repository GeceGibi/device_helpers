import 'package:device_helpers/device_helpers.dart';
import 'package:device_helpers/device_helpers_method_channel.dart';
import 'package:device_helpers/device_helpers_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _FakeHelpersPlatform extends FlutterHelpersPlatform
    with MockPlatformInterfaceMixin {
  DeviceInfo info = DeviceInfo(manufacturer: 'TestCo', os: 'android');
  TrackingRequestStatus trackingStatus = TrackingRequestStatus.authorized;
  String? idfa = 'idfa-test';
  bool badgeGranted = true;
  int? lastBadge;
  bool appSettingsOpened = false;
  bool notificationSettingsOpened = false;

  @override
  Future<DeviceInfo> getInfo() async => info;

  @override
  Future<TrackingRequestStatus> requestTrackingAuthorization() async =>
      trackingStatus;

  @override
  Future<String?> getIdfa() async => idfa;

  @override
  Future<void> badgeUpdate(int value) async {
    lastBadge = value;
  }

  @override
  Future<bool> badgeUpdateRequest() async => badgeGranted;

  @override
  Future<void> openAppSettings() async {
    appSettingsOpened = true;
  }

  @override
  Future<void> openAppNotificationSettings() async {
    notificationSettingsOpened = true;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final initialPlatform = FlutterHelpersPlatform.instance;

  test('MethodChannelHelpers is the default instance', () {
    expect(initialPlatform, isA<MethodChannelHelpers>());
  });

  test('DeviceHelpers delegates to the platform instance', () async {
    final fake = _FakeHelpersPlatform();
    FlutterHelpersPlatform.instance = fake;
    addTearDown(() {
      FlutterHelpersPlatform.instance = MethodChannelHelpers();
    });

    expect(await DeviceHelpers.getInfo(), fake.info);
    expect(
      await DeviceHelpers.requestTrackingAuthorization(),
      TrackingRequestStatus.authorized,
    );
    expect(await DeviceHelpers.getIdfa(), 'idfa-test');
    expect(await DeviceHelpers.updateBadgeRequest(), isTrue);
    expect(await DeviceHelpers.requestBadgeUpdate(), isTrue);

    await DeviceHelpers.badgeUpdate(7);
    expect(fake.lastBadge, 7);

    await DeviceHelpers.updateBadge(9);
    expect(fake.lastBadge, 9);

    await DeviceHelpers.openAppSettings();
    await DeviceHelpers.openAppNotificationSettings();
    expect(fake.appSettingsOpened, isTrue);
    expect(fake.notificationSettingsOpened, isTrue);
  });
}
