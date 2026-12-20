import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

// ─────────────────────────────────────────────
//  Model
// ─────────────────────────────────────────────

/// Urutan/format nama spesies. Contoh teks dipakai di daftar pilihan.
enum SpeciesNameStyle {
  commonFirst('Common name first'),
  scientificFirst('Scientific name first'),
  scientificOnly('Scientific name only');

  const SpeciesNameStyle(this.label);

  final String label;
}

/// Tingkat ukuran teks. [scale] dipakai sebagai `TextScaler.linear`.
enum TextSizeLevel {
  small('Small', 0.85),
  standard('Default', 1.0),
  large('Large', 1.2);

  const TextSizeLevel(this.label, this.scale);

  final String label;
  final double scale;
}

enum DistanceUnitOption {
  kilometers('Kilometers (km)', '0.8 km away'),
  miles('Miles (mi)', '0.5 mi away');

  const DistanceUnitOption(this.label, this.example);

  final String label;
  final String example;
}

String _themeModeLabel(ThemeMode mode) => switch (mode) {
  ThemeMode.system => 'System',
  ThemeMode.light => 'Light',
  ThemeMode.dark => 'Dark',
};

// Data contoh untuk tampilan (bukan data pengguna).
const _exampleCommonName = 'Sumatran orangutan';
const _exampleScientificName = 'Pongo abelii';

// ─────────────────────────────────────────────
//  Page
// ─────────────────────────────────────────────

/// Sub-halaman Settings › App Appearance: tema, format nama spesies,
/// ukuran teks, dan satuan jarak.
///
/// Halaman ini menyimpan pilihan di state lokal dan memanggil fungsi
/// `_apply...` yang masih kosong. Di sanalah nanti perubahan diteruskan ke
/// seluruh aplikasi (lihat TODO).
class AppAppearancePage extends StatefulWidget {
  const AppAppearancePage({
    super.key,
    this.themeMode = ThemeMode.system,
    this.speciesNameStyle = SpeciesNameStyle.commonFirst,
    this.textSize = TextSizeLevel.standard,
    this.distanceUnit = DistanceUnitOption.kilometers,
  });

  final ThemeMode themeMode;
  final SpeciesNameStyle speciesNameStyle;
  final TextSizeLevel textSize;
  final DistanceUnitOption distanceUnit;

  @override
  State<AppAppearancePage> createState() => _AppAppearancePageState();
}

class _AppAppearancePageState extends State<AppAppearancePage> {
  late ThemeMode _themeMode = widget.themeMode;
  late SpeciesNameStyle _speciesNameStyle = widget.speciesNameStyle;
  late TextSizeLevel _textSize = widget.textSize;
  late DistanceUnitOption _distanceUnit = widget.distanceUnit;

  // ── Hook perubahan ke seluruh aplikasi (sengaja kosong) ──────────────

  // TODO: teruskan ke MaterialApp.themeMode lewat state/controller global
  // dan simpan ke penyimpanan lokal.
  void _applyThemeMode(ThemeMode mode) {}

  // TODO: simpan pilihan dan baca di semua tempat yang menampilkan nama
  // spesies (lewat satu helper format nama).
  void _applySpeciesNameStyle(SpeciesNameStyle style) {}

  // TODO: terapkan TextScaler.linear(level.scale) di MaterialApp.builder
  // agar berlaku di seluruh halaman.
  void _applyTextSize(TextSizeLevel level) {}

  // TODO: simpan pilihan dan baca di semua tempat yang menampilkan jarak
  // (lewat satu helper format jarak).
  void _applyDistanceUnit(DistanceUnitOption unit) {}

  // ── Feedback ─────────────────────────────────────────────────────────

  /// Toast konfirmasi perubahan. Gaya sama dengan toast di Profile
  /// (primaryContainer, floating, WsRadius.md).
  void _showChangedToast(String message) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: cs.primaryContainer,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(WsRadius.md),
          ),
          duration: const Duration(seconds: 3),
          content: Row(
            children: [
              Icon(Icons.check_circle_outline, color: cs.onPrimaryContainer),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: tt.bodyMedium!.copyWith(
                    color: cs.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }

  // ── Handler ──────────────────────────────────────────────────────────

  void _onThemeChanged(ThemeMode mode) {
    if (mode == _themeMode) return;
    setState(() => _themeMode = mode);
    _applyThemeMode(mode);
    _showChangedToast('Theme set to ${_themeModeLabel(mode)}');
  }

  void _onSpeciesNameChanged(SpeciesNameStyle? style) {
    if (style == null || style == _speciesNameStyle) return;
    setState(() => _speciesNameStyle = style);
    _applySpeciesNameStyle(style);
    _showChangedToast('Species names set to ${style.label}');
  }

  void _onDistanceUnitChanged(DistanceUnitOption? unit) {
    if (unit == null || unit == _distanceUnit) return;
    setState(() => _distanceUnit = unit);
    _applyDistanceUnit(unit);
    _showChangedToast('Distance units set to ${unit.label}');
  }

  Future<void> _pickTextSize() async {
    final picked = await showDialog<TextSizeLevel>(
      context: context,
      builder: (_) => _TextSizeDialog(initial: _textSize),
    );
    // Cancel / tap di luar → null → tidak ada perubahan.
    if (!mounted || picked == null || picked == _textSize) return;
    setState(() => _textSize = picked);
    _applyTextSize(picked);
    _showChangedToast('Text size set to ${picked.label}');
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('App Appearance')),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          // Batas lebar supaya tidak melebar di layar lebar (tablet / web).
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              children: [
                _SectionHeader('Theme', isFirst: true),
                Row(
                  children: [
                    for (final mode in ThemeMode.values) ...[
                      if (mode != ThemeMode.values.first)
                        const SizedBox(width: 12),
                      Expanded(
                        child: _ThemeOptionCard(
                          mode: mode,
                          selected: mode == _themeMode,
                          onTap: () => _onThemeChanged(mode),
                        ),
                      ),
                    ],
                  ],
                ),
                const _SectionHeader('Text'),
                _SectionCard(
                  child: ListTile(
                    onTap: _pickTextSize,
                    contentPadding: _tilePadding,
                    leading: const _TileIcon(Icons.text_fields),
                    title: const _TileTitle('Text size'),
                    subtitle: _TileSubtitle(_textSize.label),
                    // Chevron: penanda bahwa baris ini bisa diketuk.
                    trailing: Icon(
                      Icons.chevron_right,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ),
                const _SectionHeader('Species names'),
                _SectionCard(
                  child: RadioGroup<SpeciesNameStyle>(
                    groupValue: _speciesNameStyle,
                    onChanged: _onSpeciesNameChanged,
                    child: Column(
                      children: [
                        for (final style in SpeciesNameStyle.values) ...[
                          if (style != SpeciesNameStyle.values.first)
                            const _TileDivider(),
                          RadioListTile<SpeciesNameStyle>(
                            value: style,
                            contentPadding: _tilePadding,
                            title: _TileTitle(style.label),
                            subtitle: _SpeciesExample(style),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const _SectionHeader('Distance units'),
                _SectionCard(
                  child: RadioGroup<DistanceUnitOption>(
                    groupValue: _distanceUnit,
                    onChanged: _onDistanceUnitChanged,
                    child: Column(
                      children: [
                        for (final unit in DistanceUnitOption.values) ...[
                          if (unit != DistanceUnitOption.values.first)
                            const _TileDivider(),
                          RadioListTile<DistanceUnitOption>(
                            value: unit,
                            contentPadding: _tilePadding,
                            title: _TileTitle(unit.label),
                            subtitle: _TileSubtitle(unit.example),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Theme option card
// ─────────────────────────────────────────────

class _ThemeOptionCard extends StatelessWidget {
  const _ThemeOptionCard({
    required this.mode,
    required this.selected,
    required this.onTap,
  });

  final ThemeMode mode;
  final bool selected;
  final VoidCallback onTap;

  String get _label => _themeModeLabel(mode);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      label: '$_label theme',
      child: ExcludeSemantics(
        child: Card(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          color: selected ? cs.primaryContainer : null,
          shape: RoundedRectangleBorder(
            borderRadius: const BorderRadius.all(WsRadius.lg),
            side: BorderSide(
              // Pilihan aktif ditandai warna + ketebalan garis, bukan warna
              // saja.
              color: selected ? cs.primary : cs.outlineVariant,
              width: selected ? 2 : 1.5,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Stack(
                children: [
                  Column(
                    children: [
                      _MiniScreen(mode: mode),
                      const SizedBox(height: 8),
                      Text(
                        _label,
                        style: tt.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: cs.onSurface,
                        ),
                      ),
                    ],
                  ),
                  // Badge centang: penanda aktif selain warna garis.
                  if (selected)
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: cs.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.check, size: 14, color: cs.onPrimary),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Warna ilustrasi mini-layar. Sengaja tetap (tidak mengikuti tema aktif)
/// karena menggambarkan tampilan light/dark itu sendiri.
class _PreviewPalette {
  const _PreviewPalette({
    required this.header,
    required this.background,
    required this.line,
  });

  final Color header;
  final Color background;
  final Color line;

  static const light = _PreviewPalette(
    header: Color(0xFF2D6A3E),
    background: Color(0xFFF3F6F0),
    line: Color(0xFFC8D2C5),
  );

  static const dark = _PreviewPalette(
    header: Color(0xFF8DB38F),
    background: Color(0xFF1C211C),
    line: Color(0xFF5B685A),
  );
}

class _MiniScreen extends StatelessWidget {
  const _MiniScreen({required this.mode});

  final ThemeMode mode;

  static const double _height = 56;

  @override
  Widget build(BuildContext context) {
    final halves = switch (mode) {
      ThemeMode.system => const [_PreviewPalette.light, _PreviewPalette.dark],
      ThemeMode.light => const [_PreviewPalette.light],
      ThemeMode.dark => const [_PreviewPalette.dark],
    };

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        height: _height,
        width: double.infinity,
        child: Row(
          children: [
            for (final palette in halves)
              Expanded(
                child: _MiniHalf(palette: palette, compact: halves.length > 1),
              ),
          ],
        ),
      ),
    );
  }
}

class _MiniHalf extends StatelessWidget {
  const _MiniHalf({required this.palette, required this.compact});

  final _PreviewPalette palette;

  /// true → dua garis pendek (setengah layar); false → garis panjang.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    Widget line(double factor) => FractionallySizedBox(
      widthFactor: factor,
      child: Container(
        height: 5,
        decoration: BoxDecoration(
          color: palette.line,
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    );

    return Column(
      children: [
        Container(height: 12, color: palette.header),
        Expanded(
          child: Container(
            color: palette.background,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: compact
                  ? [line(1), const SizedBox(height: 4), line(0.7)]
                  : [line(1), const SizedBox(height: 4), line(1)],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  Species example (nama ilmiah dicetak miring)
// ─────────────────────────────────────────────

class _SpeciesExample extends StatelessWidget {
  const _SpeciesExample(this.style);

  final SpeciesNameStyle style;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final base = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final italic = base?.copyWith(fontStyle: FontStyle.italic);

    final spans = switch (style) {
      SpeciesNameStyle.commonFirst => [
        const TextSpan(text: '$_exampleCommonName · '),
        TextSpan(text: _exampleScientificName, style: italic),
      ],
      SpeciesNameStyle.scientificFirst => [
        TextSpan(text: _exampleScientificName, style: italic),
        const TextSpan(text: ' · $_exampleCommonName'),
      ],
      SpeciesNameStyle.scientificOnly => [
        TextSpan(text: _exampleScientificName, style: italic),
      ],
    };

    return Text.rich(TextSpan(style: base, children: spans));
  }
}

// ─────────────────────────────────────────────
//  Text size dialog (slider + live preview)
// ─────────────────────────────────────────────

class _TextSizeDialog extends StatefulWidget {
  const _TextSizeDialog({required this.initial});

  final TextSizeLevel initial;

  @override
  State<_TextSizeDialog> createState() => _TextSizeDialogState();
}

class _TextSizeDialogState extends State<_TextSizeDialog> {
  // Nilai sementara: baru diterapkan saat Apply ditekan.
  late TextSizeLevel _level = widget.initial;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return AlertDialog(
      title: Text('Text size', style: tt.titleLarge?.copyWith(fontSize: 24)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose how large text appears in WildSpot.',
              style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(
                'Preview',
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
            ),
            const SizedBox(height: 4),
            _TextSizePreview(scale: _level.scale),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  'A',
                  style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                Expanded(
                  child: Slider(
                    value: _level.index.toDouble(),
                    min: 0,
                    max: (TextSizeLevel.values.length - 1).toDouble(),
                    divisions: TextSizeLevel.values.length - 1,
                    semanticFormatterCallback: (v) =>
                        TextSizeLevel.values[v.round()].label,
                    // Preview ikut berubah saat slider digeser (real time).
                    onChanged: (v) => setState(
                      () => _level = TextSizeLevel.values[v.round()],
                    ),
                  ),
                ),
                Text(
                  'A',
                  style: tt.headlineSmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            _SliderLabels(
              selected: _level,
              onSelected: (l) => setState(() => _level = l),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_level),
          child: const Text('Apply'),
        ),
      ],
    );
  }
}

class _TextSizePreview extends StatelessWidget {
  const _TextSizePreview({required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final mq = MediaQuery.of(context);

    // Skala absolut untuk preview, terlepas dari skala aplikasi saat ini.
    Widget content(double s) => MediaQuery(
      data: mq.copyWith(textScaler: TextScaler.linear(s)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _exampleCommonName,
            style: tt.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: cs.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            _exampleScientificName,
            style: tt.bodySmall?.copyWith(
              fontStyle: FontStyle.italic,
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLowest,
        borderRadius: const BorderRadius.all(WsRadius.md),
      ),
      // Ukuran kotak dikunci ke ukuran teks terbesar (salinan tak terlihat),
      // sehingga hanya teks yang berubah saat slider digeser.
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Visibility(
            visible: false,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: content(TextSizeLevel.values.last.scale),
          ),
          content(scale),
        ],
      ),
    );
  }
}

/// Label Small / Default / Large di bawah slider; yang aktif ditebalkan dan
/// berwarna primary. Label juga bisa diketuk (target sentuh lebih besar dari
/// thumb slider).
class _SliderLabels extends StatelessWidget {
  const _SliderLabels({required this.selected, required this.onSelected});

  final TextSizeLevel selected;
  final ValueChanged<TextSizeLevel> onSelected;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    const alignments = [
      Alignment.centerLeft,
      Alignment.center,
      Alignment.centerRight,
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          for (final level in TextSizeLevel.values)
            Expanded(
              child: Align(
                alignment: alignments[level.index],
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => onSelected(level),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 48),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Align(
                        widthFactor: 1,
                        child: Text(
                          level.label,
                          style: tt.labelMedium?.copyWith(
                            fontWeight: level == selected
                                ? FontWeight.w700
                                : FontWeight.w400,
                            color: level == selected
                                ? cs.primary
                                : cs.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Building blocks (gaya sama dengan SettingsPage)
// ─────────────────────────────────────────────

const _tilePadding = EdgeInsets.symmetric(horizontal: 16, vertical: 4);

/// Subheader di luar kartu. [isFirst] memakai jarak atas lebih kecil karena
/// langsung berada di bawah AppBar.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title, {this.isFirst = false});

  final String title;
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, isFirst ? 16 : 24, 16, 8),
      child: Semantics(
        header: true,
        child: Text(title, style: tt.labelLarge?.copyWith(color: cs.primary)),
      ),
    );
  }
}

/// Card dengan bentuk yang sama dengan halaman Settings lain.
class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(WsRadius.lg),
        side: BorderSide(color: cs.outlineVariant, width: 1),
      ),
      child: child,
    );
  }
}

class _TileIcon extends StatelessWidget {
  const _TileIcon(this.icon);

  final IconData icon;

  @override
  Widget build(BuildContext context) =>
      Icon(icon, color: Theme.of(context).colorScheme.primary);
}

class _TileTitle extends StatelessWidget {
  const _TileTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: Theme.of(
      context,
    ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
  );
}

class _TileSubtitle extends StatelessWidget {
  const _TileSubtitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _TileDivider extends StatelessWidget {
  const _TileDivider();

  // indent 56 = padding 16 + ikon/radio 24 + jarak 16, sejajar teks.
  @override
  Widget build(BuildContext context) =>
      const Divider(height: 1, indent: 56, endIndent: 16);
}