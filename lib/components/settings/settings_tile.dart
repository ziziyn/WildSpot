import 'package:flutter/material.dart';

/// Satu baris menu di dalam [SettingsSection].
///
/// Gaya teks dan ikon disamakan dengan baris di `SettingsPage`:
/// ikon `primary`, judul bodyLarge w600, subtitle bodySmall `onSurfaceVariant`.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.subtitleTrailing,
    this.trailing,
    this.showChevron = true,
    this.iconColor,
    this.onTap,
    this.enabled = true,
  });

  final IconData icon;
  final String title;
  final String? subtitle;

  /// `false` → baris tidak bisa ditekan dan isinya memakai warna disabled M3.
  final bool enabled;

  /// Widget kecil setelah teks subtitle (mis. ikon centang email).
  final Widget? subtitleTrailing;

  /// Menggantikan chevron (mis. tombol "Disconnect").
  final Widget? trailing;
  final bool showChevron;

  /// Null → `colorScheme.primary`.
  final Color? iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final subtitle = this.subtitle;
    final disabledColor = cs.onSurface.withValues(alpha: 0.38);
    final subtitleStyle = tt.bodySmall?.copyWith(
      color: enabled ? cs.onSurfaceVariant : disabledColor,
    );

    // Teks ≥150%: tombol di kanan (mis. "Disconnect") memakan lebar sehingga
    // judul terpotong di tengah kata. Tombol dipindah ke bawah subtitle.
    final largeText = MediaQuery.textScalerOf(context).scale(1) >= 1.5;
    final trailingBelow = largeText && trailing != null;

    Widget? subtitleWidget;
    if (subtitle != null) {
      final text = Text(subtitle, style: subtitleStyle);
      subtitleWidget = subtitleTrailing == null
          ? text
          : Row(
              children: [
                Flexible(child: text),
                const SizedBox(width: 6),
                subtitleTrailing!,
              ],
            );
    }

    return ListTile(
      enabled: enabled,
      onTap: onTap,
      // Teks besar → baris tinggi: ikon sejajar baris pertama judul.
      titleAlignment: largeText ? ListTileTitleAlignment.top : null,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Icon(
        icon,
        color: enabled ? (iconColor ?? cs.primary) : disabledColor,
      ),
      title: Text(
        title,
        style: tt.bodyLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: enabled ? null : disabledColor,
        ),
      ),
      subtitle: trailingBelow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [?subtitleWidget, trailing!],
            )
          : subtitleWidget,
      trailing: trailingBelow
          ? null
          : trailing ??
              (showChevron
                  ? Icon(Icons.chevron_right, color: cs.onSurfaceVariant)
                  : null),
    );
  }
}

/// Baris dengan Switch. Memakai [SwitchListTile] sehingga seluruh baris
/// bisa ditekan, bukan hanya tombol switch-nya.
class SettingsSwitchTile extends StatelessWidget {
  const SettingsSwitchTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final subtitle = this.subtitle;
    // State disabled M3: konten memakai onSurface 38% agar jelas tidak bisa
    // diubah (bukan hanya switch-nya yang pudar).
    final enabled = onChanged != null;
    final disabledColor = cs.onSurface.withValues(alpha: 0.38);
    final titleText = Text(
      title,
      style: tt.bodyLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: enabled ? null : disabledColor,
      ),
    );
    final subtitleText = subtitle == null
        ? null
        : Text(
            subtitle,
            style: tt.bodySmall?.copyWith(
              color: enabled ? cs.onSurfaceVariant : disabledColor,
            ),
          );
    final leadingIcon =
        Icon(icon, color: enabled ? cs.primary : disabledColor);

    // Teks ≥150%: switch di kanan membuat judul patah di tengah kata.
    // Aturannya sama dengan SettingsTile: kontrol pindah ke bawah teks.
    final largeText = MediaQuery.textScalerOf(context).scale(1) >= 1.5;
    if (largeText) {
      final onChanged = this.onChanged;
      return MergeSemantics(
        child: ListTile(
          enabled: onChanged != null,
          titleAlignment: ListTileTitleAlignment.top,
          onTap: onChanged == null ? null : () => onChanged(!value),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: leadingIcon,
          title: titleText,
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ?subtitleText,
              const SizedBox(height: 8),
              Switch(value: value, onChanged: onChanged),
            ],
          ),
        ),
      );
    }

    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      secondary: leadingIcon,
      title: titleText,
      subtitle: subtitleText,
    );
  }
}

/// Satu pilihan radio. Harus berada di bawah `RadioGroup<T>` yang memegang
/// nilai terpilih dan `onChanged`.
class SettingsRadioTile<T> extends StatelessWidget {
  const SettingsRadioTile({
    super.key,
    required this.value,
    required this.title,
    this.subtitle,
  });

  final T value;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final subtitle = this.subtitle;

    // Area radio 40dp (ikon biasa 24dp). Padding kiri 8 + jarak 8 membuat
    // pusat lingkaran sejajar ikon (x 28) dan judul mulai di x 56, sejajar
    // divider dan judul baris lain.
    final largeText = MediaQuery.textScalerOf(context).scale(1) >= 1.5;
    return ListTileTheme.merge(
      horizontalTitleGap: 8,
      titleAlignment: largeText ? ListTileTitleAlignment.top : null,
      child: RadioListTile<T>(
        value: value,
        contentPadding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
        title: Text(
          title,
          style: tt.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle,
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
      ),
    );
  }
}
