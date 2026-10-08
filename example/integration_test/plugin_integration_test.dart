import 'package:device_helpers/device_helpers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// Host-side check. Unit tests cannot reach the Android or iOS implementation.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('getInfo returns a device snapshot', (tester) async {
    final info = await DeviceHelpers.getInfo();

    expect(info.os, isNotEmpty);
  });
}
