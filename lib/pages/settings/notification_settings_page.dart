import 'package:flutter/material.dart';

import '../../components/settings/settings_banner.dart';
import '../../components/settings/settings_dialogs.dart';
import '../../components/settings/settings_feedback.dart';
import '../../components/settings/settings_section.dart';
import '../../components/settings/settings_tile.dart';
import '../../core/device_permissions.dart';
import '../../core/refresh_on_resume.dart';
import '../../core/settings_scope.dart';
import '../../models/app_settings.dart';

/// Sub-halaman Settings › Notifications: jenis notifikasi yang dikirim dan
/// jam tenang. Semua nilai disimpan lewat [SettingsScope].
class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key, this.permissions});

  /// Null → [DevicePermissions.instance].
  final DevicePermissions? permissions;

  @override
  State<NotificationSettingsPage> createState() =>
      _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage>
    with WidgetsBindingObserver, RefreshOnResume<NotificationSettingsPage> {
  late final DevicePermissions _permissions =
      widget.permissions ?? DevicePermissions.instance;

  /// Null sampai status izin selesai dibaca.
  bool? _allowed;

  @override
  Future<void> onResume() async {
    final allowed = await _permissions.notificationsAllowed();
    if (mounted) setState(() => _allowed = allowed);
  }

  Future<void> _openPhoneSettings() => openPhoneSettings(
        context,
        _permissions,
        fallbackMessage: 'Change notifications in phone settings.',
      );

  static const _frequencyOptions = [
    ChoiceOption(SightingsFrequency.asTheyHappen, 'As they happen',
        'Can be several a day'),
    ChoiceOption(SightingsFrequency.weeklySummary, 'Weekly summary',
        'One message every Sunday'),
    ChoiceOption(SightingsFrequency.off, 'Off'),
  ];

  static String _frequencyLabel(SightingsFrequency f) =>
      _frequencyOptions.firstWhere((o) => o.value == f).label;

  static String _hhmm(int minutes) =>
      '${(minutes ~/ 60).toString().padLeft(2, '0')}:'
      '${(minutes % 60).toString().padLeft(2, '0')}';

  Future<void> _pickFrequency(BuildContext context) async {
    final controller = SettingsScope.of(context);
    final picked = await showChoiceDialog(
      context,
      title: 'Nearby sightings',
      options: _frequencyOptions,
      selected: controller.value.nearbySightings,
    );
    if (picked != null) {
      await controller.update(controller.value.copyWith(nearbySightings: picked));
    }
  }

  /// Satu picker per baris (Start time / End time). Batal → tidak berubah.
  Future<void> _pickTime({required bool start}) async {
    final controller = SettingsScope.of(context);
    final s = controller.value;
    final minutes = start ? s.quietStartMinutes : s.quietEndMinutes;

    final picked = await showTimePicker(
      context: context,
      helpText: start ? 'Quiet hours start' : 'Quiet hours end',
      initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
      builder: (ctx, child) => MediaQuery(
        data: MediaQuery.of(ctx).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (picked == null) return;
    final value = picked.hour * 60 + picked.minute;
    await controller.update(start
        ? controller.value.copyWith(quietStartMinutes: value)
        : controller.value.copyWith(quietEndMinutes: value));
  }

  @override
  Widget build(BuildContext context) {
    final controller = SettingsScope.of(context);
    final s = controller.value;
    final allowed = _allowed;
    // Saat notifikasi dimatikan di HP, pilihan dikunci tetapi tetap tampil.
    final on = allowed ?? false;
    void save(AppSettings next) => controller.update(next);
    ValueChanged<bool>? whenOn(ValueChanged<bool> f) => on ? f : null;

    return SettingsScaffold(
      title: 'Notifications',
      children: [
        if (allowed == true)
          SettingsBanner(
            tone: SettingsBannerTone.positive,
            icon: Icons.notifications_none_outlined,
            title: 'Notifications are on',
            message: 'Turn all off in phone settings.',
            action: OutlinedButton.icon(
              onPressed: _openPhoneSettings,
              icon: const Icon(Icons.open_in_new, size: 18),
              iconAlignment: IconAlignment.end,
              label: const Text('Phone settings'),
            ),
          )
        else if (allowed == false)
          SettingsBanner(
            icon: Icons.notifications_off_outlined,
            title: 'Notifications are off for WildSpot',
            message: 'Your choices below are kept.',
            action: FilledButton.icon(
              onPressed: _openPhoneSettings,
              icon: const Icon(Icons.open_in_new, size: 18),
              iconAlignment: IconAlignment.end,
              label: const Text('Open phone settings'),
            ),
          ),
        SettingsSection(
          title: 'Types',
          children: [
            SettingsTile(
              icon: Icons.near_me_outlined,
              title: 'Nearby sightings',
              subtitle: _frequencyLabel(s.nearbySightings),
              // Membuka dialog, bukan halaman → tanpa chevron.
              showChevron: false,
              enabled: on,
              onTap: () => _pickFrequency(context),
            ),
            SettingsSwitchTile(
              icon: Icons.flag_outlined,
              title: 'Mission reminders',
              subtitle: 'Before a mission or streak ends',
              value: s.missionReminders,
              onChanged: whenOn((v) => save(s.copyWith(missionReminders: v))),
            ),
            SettingsSwitchTile(
              icon: Icons.chat_bubble_outline,
              title: 'Replies and mentions',
              subtitle: 'Replies or tags in Community',
              value: s.repliesAndMentions,
              onChanged: whenOn((v) => save(s.copyWith(repliesAndMentions: v))),
            ),
            SettingsSwitchTile(
              icon: Icons.lightbulb_outline,
              title: 'New ID suggestions',
              subtitle: 'Someone names your observation',
              value: s.idSuggestionAlerts,
              onChanged: whenOn((v) => save(s.copyWith(idSuggestionAlerts: v))),
            ),
            SettingsSwitchTile(
              icon: Icons.military_tech_outlined,
              title: 'Badges and rank',
              subtitle: 'You earn a badge or rank up',
              value: s.badgesAndRank,
              onChanged: whenOn((v) => save(s.copyWith(badgesAndRank: v))),
            ),
            SettingsSwitchTile(
              icon: Icons.eco_outlined,
              title: 'SDG 15 news',
              subtitle: 'Monthly challenges and stories',
              value: s.newsUpdates,
              onChanged: whenOn((v) => save(s.copyWith(newsUpdates: v))),
            ),
          ],
        ),
        SettingsSection(
          title: 'Quiet hours',
          children: [
            SettingsSwitchTile(
              icon: Icons.bedtime_outlined,
              title: 'Pause at night',
              subtitle: 'Holds reminders overnight',
              value: s.pauseAtNight,
              onChanged: whenOn((v) => save(s.copyWith(pauseAtNight: v))),
            ),
            SettingsTile(
              icon: Icons.schedule,
              title: 'Start time',
              subtitle: _hhmm(s.quietStartMinutes),
              showChevron: false,
              // Jadwal hanya berarti jika Pause at night menyala.
              enabled: on && s.pauseAtNight,
              onTap: () => _pickTime(start: true),
            ),
            SettingsTile(
              icon: Icons.wb_sunny_outlined,
              title: 'End time',
              subtitle: _hhmm(s.quietEndMinutes),
              showChevron: false,
              enabled: on && s.pauseAtNight,
              onTap: () => _pickTime(start: false),
            ),
          ],
        ),
      ],
    );
  }
}
