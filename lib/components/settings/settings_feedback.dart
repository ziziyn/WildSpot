import 'package:flutter/material.dart';

import '../../core/device_permissions.dart';

/// Umpan balik untuk menu yang halaman tujuannya belum dibuat, supaya tap
/// tetap terasa diterima (bukan tombol "mati").
void showComingSoon(BuildContext context) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      const SnackBar(
        content: Text('Coming soon'),
        behavior: SnackBarBehavior.floating,
      ),
    );
}

/// Membuka pengaturan aplikasi di HP. Jika tidak bisa (mis. di web),
/// tampilkan [fallbackMessage] agar tombol tidak terasa mati.
Future<void> openPhoneSettings(
  BuildContext context,
  DevicePermissions permissions, {
  required String fallbackMessage,
}) async {
  final opened = await permissions.openAppSettings();
  if (opened || !context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(fallbackMessage),
      behavior: SnackBarBehavior.floating,
    ));
}
