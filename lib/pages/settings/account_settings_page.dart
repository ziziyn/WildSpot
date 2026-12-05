import 'package:flutter/material.dart';

import '../../components/settings/settings_dialogs.dart';
import '../../components/settings/settings_feedback.dart';
import '../../components/settings/settings_section.dart';
import '../../components/settings/settings_tile.dart';
import '../../core/feature_flags.dart';
import '../../models/account_info.dart';

/// Sub-halaman Settings › Account: cara login, keamanan, data pribadi, dan
/// hapus akun. Nama, foto, dan bio tidak diatur di sini (ada di Edit Profile).
class AccountSettingsPage extends StatefulWidget {
  const AccountSettingsPage({super.key, this.account, this.onDeleteAccount});

  /// Null → [AccountInfo.demo].
  final AccountInfo? account;

  /// Dipanggil setelah pengguna mengonfirmasi hapus akun.
  /// TODO: sambungkan ke backend (jadwalkan penghapusan 30 hari).
  final VoidCallback? onDeleteAccount;

  @override
  State<AccountSettingsPage> createState() => _AccountSettingsPageState();
}

class _AccountSettingsPageState extends State<AccountSettingsPage> {
  late final AccountInfo _info = widget.account ?? AccountInfo.demo;

  // State lokal sampai ada backend auth.
  late bool _googleConnected = _info.isGoogleConnected;

  Future<void> _disconnectGoogle() async {
    final confirmed = await showSettingsConfirmDialog(
      context,
      title: 'Disconnect Google?',
      content: const Text("You'll log in with your email and password instead."),
      confirmLabel: 'Disconnect',
    );
    if (confirmed && mounted) setState(() => _googleConnected = false);
  }

  Future<void> _deleteAccount() async {
    final confirmed = await showDeleteAccountDialog(context, _info);
    if (confirmed) widget.onDeleteAccount?.call();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final devices = _info.loggedInDevices;

    return SettingsScaffold(
      title: 'Account',
      children: [
        SettingsSection(
          title: 'Login',
          isFirst: true,
          children: [
            SettingsTile(
              icon: Icons.mail_outline,
              title: 'Email',
              // Zero-width space: alamat hanya boleh patah setelah '@'.
              subtitle: _info.email.replaceFirst('@', '@\u200B'),
              subtitleTrailing: _info.isEmailVerified
                  ? Icon(
                      Icons.check_circle,
                      size: 16,
                      color: cs.primary,
                      semanticLabel: 'Verified',
                    )
                  : null,
              onTap: () => showComingSoon(context),
            ),
            SettingsTile(
              icon: Icons.lock_outline,
              title: 'Password',
              subtitle:
                  'Last changed ${_monthsAgo(_info.passwordChangedAt)} months ago',
              onTap: () => showComingSoon(context),
            ),
            SettingsTile(
              icon: Icons.link,
              title: 'Google',
              subtitle: _googleConnected ? 'Connected' : 'Not connected',
              trailing: TextButton(
                onPressed: _googleConnected
                    ? _disconnectGoogle
                    : () => setState(() => _googleConnected = true),
                child: Text(_googleConnected ? 'Disconnect' : 'Connect'),
              ),
            ),
          ],
        ),
        if (FeatureFlags.loggedInDevices)
          SettingsSection(
            title: 'Security',
            children: [
              SettingsTile(
                icon: Icons.devices_outlined,
                title: 'Logged-in devices',
                subtitle: '${devices.length} devices · ${devices.join(' and ')}',
                onTap: () => showComingSoon(context),
              ),
            ],
          ),
        SettingsSection(
          title: 'Your data',
          children: [
            SettingsTile(
              icon: Icons.download_outlined,
              title: 'Download my data',
              subtitle: 'Your observations, sent by email',
              onTap: () => showComingSoon(context),
            ),
          ],
        ),
        SettingsSection(
          isolated: true,
          children: [
            SettingsTile(
              icon: Icons.delete_outline,
              iconColor: cs.onSurfaceVariant,
              title: 'Delete account',
              subtitle: 'Removes your observations and badges',
              showChevron: false,
              onTap: _deleteAccount,
            ),
          ],
        ),
        const SettingsFootnote(
          text: 'Your name, photo and bio are edited in Profile.',
        ),
      ],
    );
  }

  static int _monthsAgo(DateTime from) {
    final now = DateTime.now();
    return (now.year - from.year) * 12 + now.month - from.month;
  }
}

/// Konfirmasi hapus akun: menyebut apa saja yang hilang dan masa tenggang
/// 30 hari. `true` hanya jika pengguna menekan "Delete account".
Future<bool> showDeleteAccountDialog(BuildContext context, AccountInfo info) {
  Widget bullet(String text) => Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [const Text('•  '), Expanded(child: Text(text))],
        ),
      );

  return showSettingsConfirmDialog(
    context,
    icon: Icons.delete_outline,
    destructive: true,
    title: 'Delete your account?',
    confirmLabel: 'Delete account',
    cancelLabel: 'Keep account',
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('This permanently removes:'),
        bullet('${info.observationCount} observations and their photos'),
        bullet('${info.badgeCount} badges and your rank'),
        bullet('Your posts and comments'),
        const SizedBox(height: 12),
        const Text('Changed your mind? Log in within 30 days to cancel.'),
      ],
    ),
  );
}
