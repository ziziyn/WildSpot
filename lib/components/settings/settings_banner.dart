import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

enum SettingsBannerTone {
  /// Status baik (mis. izin lokasi aktif): secondaryContainer, lebih tenang
  /// daripada primaryContainer agar info status tidak lebih mencolok dari
  /// kontrol di bawahnya.
  positive,

  /// Peringatan atau catatan penting: amberFaint + onAmberFaint.
  warning,
}

/// Kotak berwarna di sub-halaman Settings.
///
/// - Tanpa [title]: catatan singkat dengan ikon kecil (mis. perlindungan
///   spesies terancam di Privacy).
/// - Dengan [title]: kartu status dengan ikon dalam lingkaran dan
///   [action] opsional (mis. status izin di Location).
class SettingsBanner extends StatelessWidget {
  const SettingsBanner({
    super.key,
    required this.icon,
    required this.message,
    this.title,
    this.tone = SettingsBannerTone.warning,
    this.action,
  });

  final IconData icon;
  final String message;
  final String? title;
  final SettingsBannerTone tone;
  final Widget? action;

  static const _actionPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 10);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final brand = context.wsBrand;
    final positive = tone == SettingsBannerTone.positive;

    final background = positive ? cs.secondaryContainer : brand.amberFaint;
    final foreground = positive ? cs.onSecondaryContainer : brand.onAmberFaint;
    // Ikon cukup 3:1 (non-text, WCAG 1.4.11); teks memakai foreground.
    final accent = positive ? cs.primary : brand.amber;
    final title = this.title;

    final messageText = Text(
      message,
      style: tt.bodyMedium?.copyWith(color: foreground),
    );

    if (title == null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: background,
          borderRadius: const BorderRadius.all(WsRadius.md),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: accent),
            const SizedBox(width: 12),
            Expanded(child: messageText),
          ],
        ),
      );
    }

    final action = this.action;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: const BorderRadius.all(WsRadius.lg),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: accent,
            child: Icon(icon, size: 22, color: cs.onPrimary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: tt.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: foreground,
                  ),
                ),
                const SizedBox(height: 2),
                messageText,
                if (action != null) ...[
                  const SizedBox(height: 12),
                  // Padding tetap: Flutter mengecilkan padding tombol saat
                  // teks diperbesar sehingga label terlihat sesak.
                  Theme(
                    data: Theme.of(context).copyWith(
                      outlinedButtonTheme: OutlinedButtonThemeData(
                        style: OutlinedButton.styleFrom(padding: _actionPadding),
                      ),
                      filledButtonTheme: FilledButtonThemeData(
                        style: FilledButton.styleFrom(padding: _actionPadding),
                      ),
                    ),
                    child: action,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
