import 'package:flutter/material.dart';

import '../../components/settings/settings_banner.dart';
import '../../components/settings/settings_dialogs.dart';
import '../../components/settings/settings_feedback.dart';
import '../../components/settings/settings_section.dart';
import '../../components/settings/settings_tile.dart';
import '../../core/settings_scope.dart';
import '../../models/app_settings.dart';
import 'location_settings_page.dart';

/// Sub-halaman Settings › Privacy: siapa yang melihat lokasi temuan dan
/// pengaturan interaksi komunitas. Nilai dibaca dan disimpan lewat
/// [SettingsScope].
class PrivacySettingsPage extends StatelessWidget {
  const PrivacySettingsPage({super.key});

  static const _visibilityOptions = [
    ChoiceOption(ProfileVisibility.everyone, 'Everyone',
        'Anyone, even without an account'),
    ChoiceOption(ProfileVisibility.communityMembers, 'Community members',
        'People logged in to WildSpot'),
    ChoiceOption(ProfileVisibility.onlyMe, 'Only me',
        'Your profile is hidden from others'),
  ];

  static String _visibilityLabel(ProfileVisibility v) =>
      _visibilityOptions.firstWhere((o) => o.value == v).label;

  Future<void> _pickVisibility(BuildContext context) async {
    final controller = SettingsScope.of(context);
    final picked = await showChoiceDialog(
      context,
      title: 'Profile visibility',
      options: _visibilityOptions,
      selected: controller.value.profileVisibility,
    );
    if (picked != null) {
      await controller.update(controller.value.copyWith(profileVisibility: picked));
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = SettingsScope.of(context);
    final s = controller.value;

    return SettingsScaffold(
      title: 'Privacy',
      children: [
        RadioGroup<LocationPrivacy>(
          groupValue: s.locationPrivacy,
          onChanged: (v) {
            if (v != null) controller.update(s.copyWith(locationPrivacy: v));
          },
          child: const SettingsSection(
            title: 'Who sees where you found it',
            isFirst: true,
            children: [
              SettingsRadioTile(
                value: LocationPrivacy.exact,
                title: 'Exact',
                subtitle: 'Everyone sees the precise spot',
              ),
              SettingsRadioTile(
                value: LocationPrivacy.approximate,
                title: 'Approximate',
                subtitle: 'Everyone sees an area of about 11 km',
              ),
              SettingsRadioTile(
                value: LocationPrivacy.hidden,
                title: 'Hidden',
                subtitle: 'Only you see the location',
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const SettingsBanner(
          icon: Icons.lock_outline,
          message: 'Threatened species, such as orangutans, are always shown '
              'as approximate to protect them from poaching.',
        ),
        SettingsSection(
          title: 'Community',
          children: [
            SettingsTile(
              icon: Icons.visibility_outlined,
              title: 'Profile visibility',
              subtitle: _visibilityLabel(s.profileVisibility),
              // Membuka dialog, bukan halaman → tanpa chevron.
              showChevron: false,
              onTap: () => _pickVisibility(context),
            ),
            SettingsSwitchTile(
              icon: Icons.emoji_events_outlined,
              title: 'Leaderboards',
              subtitle: 'Show your rank in Missions',
              value: s.leaderboards,
              onChanged: (v) => controller.update(s.copyWith(leaderboards: v)),
            ),
            SettingsSwitchTile(
              icon: Icons.lightbulb_outline,
              title: 'Allow ID suggestions',
              subtitle: 'Others can suggest a species name for your observations',
              value: s.allowIdSuggestions,
              onChanged: (v) =>
                  controller.update(s.copyWith(allowIdSuggestions: v)),
            ),
            SettingsTile(
              icon: Icons.block,
              title: 'Blocked users',
              subtitle: 'None',
              onTap: () => showComingSoon(context),
            ),
          ],
        ),
        SettingsFootnote(
          text: 'How WildSpot gets your location is set in Location. '
              'Read more in the Privacy Policy.',
          links: {
            'Location': () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const LocationSettingsPage(),
                  ),
                ),
            'Privacy Policy': () => showComingSoon(context),
          },
        ),
      ],
    );
  }
}
