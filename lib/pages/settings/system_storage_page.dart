import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

// ─────────────────────────────────────────────
//  Model
// ─────────────────────────────────────────────

/// Kualitas foto saat diunggah. Teks dikumpulkan di enum agar dialog dan
/// subtitle di halaman selalu sinkron (Single Source of Truth).
enum UploadPhotoQuality {
  high(
    label: 'High',
    description: 'Good for species ID, larger files',
    summary: 'High · good for ID, larger files',
  ),
  standard(
    label: 'Standard',
    description: 'Balanced quality and file size',
    summary: 'Standard · balanced quality and size',
  ),
  low(
    label: 'Low',
    description: 'Smallest files, saves the most data',
    summary: 'Low · smallest files, saves data',
  );

  const UploadPhotoQuality({
    required this.label,
    required this.description,
    required this.summary,
  });

  final String label;
  final String description;
  final String summary;
}

// ─────────────────────────────────────────────
//  Page
// ─────────────────────────────────────────────

/// Sub-halaman Settings › System & Storage: ringkasan penyimpanan,
/// pengaturan foto, data saver, dan pembersihan cache.
///
/// Halaman ini hanya mengelola tampilan dan state lokal. Penyimpanan nilai
/// ke storage/controller dilakukan pemanggil lewat callback `on...Changed`
/// dan [onClearCache], sehingga UI tidak terikat pada lapisan data.
class SystemStoragePage extends StatefulWidget {
  const SystemStoragePage({
    super.key,
    this.photoCacheMb = 96,
    this.appDataMb = 44,
    this.uploadQuality = UploadPhotoQuality.high,
    this.saveToGallery = true,
    this.dataSaver = false,
    this.onUploadQualityChanged,
    this.onSaveToGalleryChanged,
    this.onDataSaverChanged,
    this.onClearCache,
  });

  /// Ukuran awal cache foto dan data aplikasi, dalam MB.
  final int photoCacheMb;
  final int appDataMb;

  final UploadPhotoQuality uploadQuality;
  final bool saveToGallery;
  final bool dataSaver;

  final ValueChanged<UploadPhotoQuality>? onUploadQualityChanged;
  final ValueChanged<bool>? onSaveToGalleryChanged;
  final ValueChanged<bool>? onDataSaverChanged;

  /// Dipanggil saat pengguna menekan Clear. Observasi pengguna tidak boleh
  /// ikut terhapus; hanya cache foto.
  final Future<void> Function()? onClearCache;

  @override
  State<SystemStoragePage> createState() => _SystemStoragePageState();
}

class _SystemStoragePageState extends State<SystemStoragePage> {
  late int _photoCacheMb = widget.photoCacheMb;
  late UploadPhotoQuality _quality = widget.uploadQuality;
  late bool _saveToGallery = widget.saveToGallery;
  late bool _dataSaver = widget.dataSaver;
  bool _clearing = false;

  Future<void> _pickQuality() async {
    final picked = await showDialog<UploadPhotoQuality>(
      context: context,
      builder: (_) => _QualityDialog(selected: _quality),
    );
    // Cancel / tap di luar → null → tidak ada perubahan.
    if (picked == null || picked == _quality) return;
    setState(() => _quality = picked);
    widget.onUploadQualityChanged?.call(picked);
  }

  Future<void> _clearCache() async {
    if (_clearing) return;
    setState(() => _clearing = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await widget.onClearCache?.call();
      if (!mounted) return;
      setState(() => _photoCacheMb = 0);
      _showClearedToast();
    } catch (_) {
      if (!mounted) return;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Couldn\'t clear cache. Try again.')),
        );
    } finally {
      if (mounted) setState(() => _clearing = false);
    }
  }

  /// Toast konfirmasi setelah cache dibersihkan. Gaya sama dengan toast
  /// di Profile (primaryContainer, floating, WsRadius.md).
  void _showClearedToast() {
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
                  'Photo cache cleared',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('System & Storage')),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          // Batas lebar supaya tidak melebar di layar lebar (tablet / web).
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                _StorageSummaryCard(
                  photoCacheMb: _photoCacheMb,
                  appDataMb: widget.appDataMb,
                ),
                _Section(
                  title: 'Photos',
                  children: [
                    ListTile(
                      onTap: _pickQuality,
                      contentPadding: _tilePadding,
                      leading: const _TileIcon(Icons.image_outlined),
                      title: const _TileTitle('Upload photo quality'),
                      subtitle: _TileSubtitle(_quality.summary),
                    ),
                    const _TileDivider(),
                    SwitchListTile(
                      value: _saveToGallery,
                      onChanged: (v) {
                        setState(() => _saveToGallery = v);
                        widget.onSaveToGalleryChanged?.call(v);
                      },
                      contentPadding: _tilePadding,
                      secondary: const _TileIcon(Icons.download_outlined),
                      title: const _TileTitle('Save to gallery'),
                      subtitle: const _TileSubtitle(
                        'Keeps a copy of camera photos on your phone',
                      ),
                    ),
                  ],
                ),
                _Section(
                  title: 'Data usage',
                  children: [
                    SwitchListTile(
                      value: _dataSaver,
                      onChanged: (v) {
                        setState(() => _dataSaver = v);
                        widget.onDataSaverChanged?.call(v);
                      },
                      contentPadding: _tilePadding,
                      secondary: const _TileIcon(Icons.signal_cellular_alt),
                      title: const _TileTitle('Data saver'),
                      subtitle: const _TileSubtitle(
                        'Smaller photos in feeds on mobile data',
                      ),
                    ),
                  ],
                ),
                _Section(
                  title: 'Cache',
                  children: [
                    ListTile(
                      contentPadding: _tilePadding,
                      leading: const _TileIcon(Icons.delete_outline),
                      title: const _TileTitle('Photo cache'),
                      subtitle: _TileSubtitle(
                        '$_photoCacheMb MB · Your observations are kept',
                      ),
                      // Tidak ada yang perlu dibersihkan / sedang berjalan
                      // → tombol nonaktif (pencegahan kesalahan).
                      trailing: TextButton(
                        onPressed: (_photoCacheMb == 0 || _clearing)
                            ? null
                            : _clearCache,
                        child: const Text('Clear'),
                      ),
                    ),
                  ],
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
//  Summary card
// ─────────────────────────────────────────────

class _StorageSummaryCard extends StatelessWidget {
  const _StorageSummaryCard({
    required this.photoCacheMb,
    required this.appDataMb,
  });

  final int photoCacheMb;
  final int appDataMb;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final total = photoCacheMb + appDataMb;
    final cacheColor = cs.primary;
    final dataColor = cs.primary.withValues(alpha: 0.5);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: _cardShape(cs),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Semantics(
          container: true,
          label: '$total MB used by WildSpot. '
              'Photo cache $photoCacheMb MB. App data $appDataMb MB.',
          child: ExcludeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '$total MB',
                      style: tt.headlineLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: cs.onSurface,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'used by WildSpot',
                      style: tt.bodySmall?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _SegmentedBar(
                  photoCacheMb: photoCacheMb,
                  appDataMb: appDataMb,
                  cacheColor: cacheColor,
                  dataColor: dataColor,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 24,
                  runSpacing: 8,
                  children: [
                    _LegendItem(
                      color: cacheColor,
                      label: 'Photo cache  $photoCacheMb MB',
                    ),
                    _LegendItem(
                      color: dataColor,
                      label: 'App data  $appDataMb MB',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Bar dua segmen dengan jeda tipis di antaranya. Lebar tiap segmen
/// proporsional terhadap ukurannya; segmen berukuran 0 tidak digambar.
class _SegmentedBar extends StatelessWidget {
  const _SegmentedBar({
    required this.photoCacheMb,
    required this.appDataMb,
    required this.cacheColor,
    required this.dataColor,
  });

  final int photoCacheMb;
  final int appDataMb;
  final Color cacheColor;
  final Color dataColor;

  static const double _height = 8;
  static const Duration _duration = Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final total = photoCacheMb + appDataMb;

    if (total == 0) {
      // Kosong → track abu-abu penuh agar bar tidak tampak hilang.
      return Container(
        width: double.infinity,
        height: _height,
        decoration: BoxDecoration(
          color: cs.onSurface.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(_height),
        ),
      );
    }

    final cacheFraction = photoCacheMb / total;

    // Animasi saat cache dibersihkan sebagai umpan balik perubahan.
    return TweenAnimationBuilder<double>(
      tween: Tween(end: cacheFraction),
      duration: _duration,
      curve: Curves.easeOutCubic,
      builder: (context, fraction, _) {
        const scale = 1000;
        final cacheFlex = (fraction * scale).round();
        final dataFlex = scale - cacheFlex;
        return SizedBox(
          height: _height,
          child: Row(
            // Stretch: tanpa ini segmen (tanpa child) bertinggi 0 dan
            // tidak terlihat.
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (cacheFlex > 0)
                Expanded(
                  flex: cacheFlex,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: cacheColor,
                      borderRadius: BorderRadius.horizontal(
                        left: const Radius.circular(_height),
                        right: Radius.circular(dataFlex > 0 ? 0 : _height),
                      ),
                    ),
                  ),
                ),
              if (cacheFlex > 0 && dataFlex > 0) const SizedBox(width: 2),
              if (dataFlex > 0)
                Expanded(
                  flex: dataFlex,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: dataColor,
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(cacheFlex > 0 ? 0 : _height),
                        right: const Radius.circular(_height),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  Quality dialog (menu + radio button)
// ─────────────────────────────────────────────

class _QualityDialog extends StatelessWidget {
  const _QualityDialog({required this.selected});

  final UploadPhotoQuality selected;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return AlertDialog(
      title: Text(
        'Upload photo quality',
        style: tt.titleLarge?.copyWith(fontSize: 20),
      ),
      contentPadding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      content: SingleChildScrollView(
        // Memilih opsi langsung menerapkan dan menutup dialog, jadi hanya
        // ada aksi Cancel (sesuai mockup).
        child: RadioGroup<UploadPhotoQuality>(
          groupValue: selected,
          onChanged: (v) {
            if (v != null) Navigator.of(context).pop(v);
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final q in UploadPhotoQuality.values)
                RadioListTile<UploadPhotoQuality>(
                  value: q,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  title: Text(
                    q.label,
                    style: tt.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    q.description,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  Building blocks (gaya sama dengan SettingsPage)
// ─────────────────────────────────────────────

const _tilePadding = EdgeInsets.symmetric(horizontal: 16, vertical: 4);

/// Bentuk kartu bersama: sudut dari token + garis tipis `outlineVariant`.
RoundedRectangleBorder _cardShape(ColorScheme cs) => RoundedRectangleBorder(
  borderRadius: const BorderRadius.all(WsRadius.lg),
  side: BorderSide(color: cs.outlineVariant, width: 1),
);

/// Subheader (di luar kartu) + satu Card berisi [children].
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          // 24dp antar-seksi (skala spacing M3), sama dengan SettingsPage.
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Semantics(
            header: true,
            child: Text(title, style: tt.labelLarge?.copyWith(color: cs.primary)),
          ),
        ),
        Card(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          shape: _cardShape(cs),
          child: Column(children: children),
        ),
      ],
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

  // indent 56 = padding 16 + ikon 24 + jarak 16, sejajar teks.
  @override
  Widget build(BuildContext context) =>
      const Divider(height: 1, indent: 56, endIndent: 16);
}