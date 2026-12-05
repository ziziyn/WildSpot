import 'package:flutter/material.dart';

import '../../components/settings/settings_banner.dart';
import '../../components/settings/settings_feedback.dart';
import '../../components/settings/settings_section.dart';
import '../../components/settings/settings_tile.dart';
import '../../core/device_permissions.dart';
import '../../core/refresh_on_resume.dart';
import '../../core/settings_scope.dart';
import 'privacy_settings_page.dart';

/// Sub-halaman Settings › Location: status izin lokasi dari sistem dan cara
/// lokasi ditambahkan ke observasi baru. Siapa yang melihat lokasi diatur
/// di halaman Privacy (tidak diulang di sini).
class LocationSettingsPage extends StatefulWidget {
  const LocationSettingsPage({super.key, this.permissions});

  /// Null → [DevicePermissions.instance].
  final DevicePermissions? permissions;

  @override
  State<LocationSettingsPage> createState() => _LocationSettingsPageState();
}

class _LocationSettingsPageState extends State<LocationSettingsPage>
    with WidgetsBindingObserver, RefreshOnResume<LocationSettingsPage> {
  late final DevicePermissions _permissions =
      widget.permissions ?? DevicePermissions.instance;

  /// Null sampai status izin selesai dibaca.
  LocationAccess? _access;

  @override
  Future<void> onResume() async {
    final access = await _permissions.location();
    if (mounted) setState(() => _access = access);
  }

  Future<void> _openPhoneSettings() => openPhoneSettings(
        context,
        _permissions,
        fallbackMessage: 'Change location access in phone settings.',
      );

  Widget _banner(LocationAccess access) {
    final button = switch (access) {
      LocationAccess.denied => FilledButton.icon(
          onPressed: _openPhoneSettings,
          icon: const Icon(Icons.open_in_new, size: 18),
          iconAlignment: IconAlignment.end,
          label: const Text('Open phone settings'),
        ),
      _ => OutlinedButton.icon(
          onPressed: _openPhoneSettings,
          icon: const Icon(Icons.open_in_new, size: 18),
          iconAlignment: IconAlignment.end,
          label: const Text('Phone settings'),
        ),
    };

    return switch (access) {
      LocationAccess.precise => SettingsBanner(
          tone: SettingsBannerTone.positive,
          icon: Icons.location_on_outlined,
          title: 'Allowed while using the app',
          message: 'Precise location is on, so observations land on the '
              'right spot.',
          action: button,
        ),
      LocationAccess.approximate => SettingsBanner(
          tone: SettingsBannerTone.positive,
          icon: Icons.location_on_outlined,
          title: 'Allowed, approximate only',
          message: 'Turn on Precise location in phone settings so '
              'observations land on the right spot.',
          action: button,
        ),
      LocationAccess.denied => SettingsBanner(
          icon: Icons.location_off_outlined,
          title: 'Location is off for WildSpot',
          message: "New observations won't have a location. Your choices "
              'below are kept.',
          action: button,
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final controller = SettingsScope.of(context);
    final s = controller.value;
    final access = _access;
    // Saat izin ditolak, switch tidak bisa diubah tetapi nilainya tetap tampil.
    final enabled = access != null && access != LocationAccess.denied;

    return SettingsScaffold(
      title: 'Location',
      children: [
        if (access != null) _banner(access),
        SettingsSection(
          title: 'New observations',
          children: [
            SettingsSwitchTile(
              icon: Icons.photo_camera_outlined,
              title: 'Location tagging',
              subtitle: 'Adds your spot to camera photos',
              value: s.locationTagging,
              onChanged: enabled
                  ? (v) => controller.update(s.copyWith(locationTagging: v))
                  : null,
            ),
            SettingsSwitchTile(
              icon: Icons.image_outlined,
              title: 'Photo location',
              subtitle: 'Uses gallery photo locations',
              value: s.photoLocation,
              onChanged: enabled
                  ? (v) => controller.update(s.copyWith(photoLocation: v))
                  : null,
            ),
          ],
        ),
        SettingsFootnote(
          text: 'WildSpot only uses your location while the app is open. '
              'Who sees your observation locations is set in Privacy.',
          links: {
            'Privacy': () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const PrivacySettingsPage(),
                  ),
                ),
          },
        ),
      ],
    );
  }
}
