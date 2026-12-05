// DEV ONLY — pratinjau sub-halaman Settings untuk screenshot laporan.
// Tidak di-import oleh app. Build: flutter build web -t lib/dev/settings_preview.dart
// Buka: http://localhost:8099/?page=account
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:http/http.dart' as http;

import '../core/app_theme.dart';
import '../core/device_permissions.dart';
import '../core/settings_scope.dart';
import '../core/user_scope.dart';
import '../pages/settings/account_settings_page.dart';
import '../pages/settings/location_settings_page.dart';
import '../pages/settings/notification_settings_page.dart';
import '../pages/settings/privacy_settings_page.dart';

final _shotKey = GlobalKey();

void main() {
  globalContext.setProperty(
    'vibeCapture'.toJS,
    ((JSString name) => _capture(name.toDart).toJS).toJS,
  );
  runApp(const _PreviewApp());
}

Future<JSString> _capture(String name) async {
  final boundary =
      _shotKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: 2);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  final res = await http.post(
    Uri.base.resolve('/vibe/shot?name=$name'),
    body: data!.buffer.asUint8List(),
  );
  return '${res.statusCode} ${image.width}x${image.height}'.toJS;
}

class _PreviewApp extends StatefulWidget {
  const _PreviewApp();

  @override
  State<_PreviewApp> createState() => _PreviewAppState();
}

class _PreviewAppState extends State<_PreviewApp> {
  final _user = UserController();
  final _settings = SettingsController()..load();

  @override
  void dispose() {
    _user.dispose();
    _settings.dispose();
    super.dispose();
  }

  Widget _page(String name, String? perm) {
    // ?perm=off / approx → simulasi izin ditolak / lokasi perkiraan.
    final permissions = MockDevicePermissions(
      locationAccess: switch (perm) {
        'off' => LocationAccess.denied,
        'approx' => LocationAccess.approximate,
        _ => LocationAccess.precise,
      },
      notifications: perm != 'off',
    );
    switch (name) {
      case 'privacy':
        return const PrivacySettingsPage();
      case 'location':
        return LocationSettingsPage(permissions: permissions);
      case 'notifications':
        return NotificationSettingsPage(permissions: permissions);
      case 'account':
      default:
        return const AccountSettingsPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final params = Uri.base.queryParameters;
    final page = params['page'] ?? 'account';
    // ?ts=2 → uji teks diperbesar 200% (WCAG 1.4.4).
    final textScale = double.tryParse(params['ts'] ?? '') ?? 1;
    return UserScope(
      controller: _user,
      child: SettingsScope(
        controller: _settings,
        child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildWsTheme(),
        builder: (context, child) => RepaintBoundary(
          key: _shotKey,
          child: MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
        ),
        home: _Launcher(page: _page(page, params['perm'])),
        ),
      ),
    );
  }
}

/// Mendorong halaman target tanpa animasi supaya AppBar punya tombol back,
/// sama seperti saat dibuka dari Settings.
class _Launcher extends StatefulWidget {
  const _Launcher({required this.page});

  final Widget page;

  @override
  State<_Launcher> createState() => _LauncherState();
}

class _LauncherState extends State<_Launcher> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.of(context).push(
        PageRouteBuilder<void>(
          pageBuilder: (_, _, _) => widget.page,
          transitionDuration: Duration.zero,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) => const Scaffold();
}
