import 'package:device_helpers/device_helpers.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ExampleApp());
}

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Device Helpers',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const DeviceHelpersPage(),
    );
  }
}

class DeviceHelpersPage extends StatefulWidget {
  const DeviceHelpersPage({super.key});

  @override
  State<DeviceHelpersPage> createState() => _DeviceHelpersPageState();
}

class _DeviceHelpersPageState extends State<DeviceHelpersPage> {
  DeviceInfo? _info;
  String? _error;
  bool _loading = true;
  String _status = '';

  @override
  void initState() {
    super.initState();
    _loadInfo();
  }

  Future<void> _loadInfo() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final info = await DeviceHelpers.getInfo();
      if (!mounted) {
        return;
      }
      setState(() {
        _info = info;
        _loading = false;
      });
    } on DeviceInfoException catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _error = e.cause;
        _loading = false;
      });
    } on Object catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _run(String label, Future<void> Function() action) async {
    try {
      await action();
      if (!mounted) {
        return;
      }
      setState(() => _status = '$label: ok');
    } on DeviceInfoException catch (e) {
      if (!mounted) {
        return;
      }
      setState(() => _status = '$label: ${e.cause}');
    } on Object catch (e) {
      if (!mounted) {
        return;
      }
      setState(() => _status = '$label: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Device Helpers'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loading ? null : _loadInfo,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Padding(padding: const EdgeInsets.all(24), child: Text(_error!)),
      );
    }

    final info = _info;
    if (info == null) {
      return const SizedBox.shrink();
    }

    final rows = <String, String>{
      'Manufacturer': info.manufacturer,
      'Brand': info.brand,
      'Model': info.model,
      'OS': '${info.os} ${info.osVersion}',
      'SDK': info.sdkVersion,
      'UUID': info.uuid,
      'App': '${info.appName} ${info.appVersion} (${info.appBuild})',
      'Bundle': info.appBundle,
      'Emulator': '${info.isEmulator}',
      'Tablet': '${info.isTablet}',
      'TV': '${info.isTV}',
      'MIUI': '${info.isMIUI}',
      'GMS': '${info.isGMS}',
      'HMS': '${info.isHMS}',
      'HarmonyOS': '${info.isHMOS}',
      'Developer mode': '${info.isDeveloperModeEnabled}',
      'Rooted': '${info.isRooted}',
      'Debug': '${info.isDebugMode}',
      'USB debugging': '${info.isUsbDebuggingEnabled}',
      'Debugger': '${info.isDebuggerAttached}',
      'Hook detected': '${info.isHookDetected}',
    };

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton(
              onPressed: () => _run('Tracking', () async {
                final status =
                    await DeviceHelpers.requestTrackingAuthorization();
                final idfa = await DeviceHelpers.getIdfa();
                if (!mounted) {
                  return;
                }
                setState(() => _status = 'Tracking: $status\nIDFA: $idfa');
              }),
              child: const Text('Request tracking'),
            ),
            FilledButton.tonal(
              onPressed: () => _run('Badge', () async {
                final granted = await DeviceHelpers.updateBadgeRequest();
                if (granted) {
                  await DeviceHelpers.badgeUpdate(1);
                }
              }),
              child: const Text('Badge +1'),
            ),
            OutlinedButton(
              onPressed: () =>
                  _run('App settings', DeviceHelpers.openAppSettings),
              child: const Text('App settings'),
            ),
            OutlinedButton(
              onPressed: () => _run(
                'Notification settings',
                DeviceHelpers.openAppNotificationSettings,
              ),
              child: const Text('Notification settings'),
            ),
          ],
        ),
        if (_status.isNotEmpty) ...[const SizedBox(height: 12), Text(_status)],
        const SizedBox(height: 16),
        ...rows.entries.map(
          (entry) => ListTile(
            dense: true,
            title: Text(entry.key),
            subtitle: Text(entry.value),
          ),
        ),
      ],
    );
  }
}
