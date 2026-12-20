import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../components/discovery_card.dart';
import '../components/user_avatar.dart';
import '../components/verified_name.dart';
import '../core/app_theme.dart';
import '../core/user_scope.dart';
import '../models/species_category.dart';

// ═══════════════════════════════════════════════════════════════════
//  MOCK DATA — ganti dengan data dari repository/API
// ═══════════════════════════════════════════════════════════════════

@immutable
class _JournalLog {
  const _JournalLog({
    required this.id,
    required this.category,
    required this.photos,
    required this.commonName,
    required this.scientificName,
    required this.description,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
    this.pinned = false,
  });

  final String id;
  final SpeciesCategory category;
  final List<String> photos;
  final String commonName;
  final String scientificName;
  final String description;
  final String location;
  final double latitude;
  final double longitude;
  final DateTime createdAt;

  /// True jika log ini di-pin ke Profile.
  final bool pinned;

  _JournalLog copyWith({bool? pinned}) => _JournalLog(
        id: id,
        category: category,
        photos: photos,
        commonName: commonName,
        scientificName: scientificName,
        description: description,
        location: location,
        latitude: latitude,
        longitude: longitude,
        createdAt: createdAt,
        pinned: pinned ?? this.pinned,
      );
}

// URL gambar = placeholder; ganti dengan foto observasi user.
const _kFloraPhoto =
    'https://images.unsplash.com/photo-1518531933037-91b2f5f229cc?w=600&q=80';
const _kFaunaPhoto =
    'https://images.unsplash.com/photo-1470093851219-69951fcbb533?w=600&q=80';
const _kFungiPhoto =
    'https://images.unsplash.com/photo-1504545102780-26774c1bb073?w=600&q=80';

// Bukan const karena DateTime tidak punya const constructor.
// Hanya log milik user yang sedang login.
final _kMockLogs = <_JournalLog>[
  _JournalLog(
    id: 'log-01',
    category: SpeciesCategory.flora,
    photos: const [_kFloraPhoto, _kFloraPhoto, _kFloraPhoto],
    commonName: 'Rare Forest Fern',
    scientificName: 'Dryopteris filix-mas',
    description: 'Found along a shaded stream bank, fronds about 40 cm long '
        'with deeply divided leaflets. Several young fiddleheads were still '
        'uncurling nearby.',
    location: 'Sherwood North',
    latitude: 53.2087,
    longitude: -1.0802,
    createdAt: DateTime(2026, 12, 19, 9, 41),
  ),
  _JournalLog(
    id: 'log-02',
    category: SpeciesCategory.fauna,
    photos: const [_kFaunaPhoto, _kFaunaPhoto],
    commonName: 'Metallic Jewel Beetle',
    scientificName: 'Buprestis aurulenta',
    description: 'Iridescent beetle resting on a sunlit oak trunk. It stayed '
        'still for several minutes before flying off.',
    location: 'Old Oak Glade',
    latitude: 53.2051,
    longitude: -1.0733,
    createdAt: DateTime(2026, 12, 18, 14, 5),
    pinned: true,
  ),
  _JournalLog(
    id: 'log-03',
    category: SpeciesCategory.fungi,
    photos: const [_kFungiPhoto],
    commonName: 'Red-Capped Mushroom',
    scientificName: 'Amanita muscaria',
    description: 'A cluster of three mushrooms with white-flecked red caps '
        'growing beneath a birch.',
    location: 'Whispering Pines',
    latitude: 53.2139,
    longitude: -1.0911,
    createdAt: DateTime(2026, 12, 16, 11, 20),
  ),
  _JournalLog(
    id: 'log-04',
    category: SpeciesCategory.flora,
    photos: const [_kFloraPhoto],
    commonName: 'Wood Anemone',
    scientificName: 'Anemone nemorosa',
    description: 'Carpet of small white flowers across the woodland floor, '
        'most still closed in the morning shade.',
    location: 'Whispering Pines',
    latitude: 53.2141,
    longitude: -1.0905,
    createdAt: DateTime(2026, 12, 14, 8, 12),
  ),
  _JournalLog(
    id: 'log-05',
    category: SpeciesCategory.fauna,
    photos: const [_kFaunaPhoto],
    commonName: 'European Robin',
    scientificName: 'Erithacus rubecula',
    description: 'Robin singing from a low branch, orange breast clearly '
        'visible against the dark foliage.',
    location: 'Sherwood North',
    latitude: 53.2090,
    longitude: -1.0798,
    createdAt: DateTime(2026, 12, 9, 16, 48),
  ),
  _JournalLog(
    id: 'log-06',
    category: SpeciesCategory.fungi,
    photos: const [_kFungiPhoto],
    commonName: 'Turkey Tail',
    scientificName: 'Trametes versicolor',
    description: 'Overlapping banded brackets on a fallen beech log.',
    location: 'Old Oak Glade',
    latitude: 53.2049,
    longitude: -1.0741,
    createdAt: DateTime(2026, 12, 3, 10, 30),
  ),
  _JournalLog(
    id: 'log-07',
    category: SpeciesCategory.flora,
    photos: const [_kFloraPhoto],
    commonName: 'Common Bluebell',
    scientificName: 'Hyacinthoides non-scripta',
    description: 'A few late bluebells flowering at the edge of the clearing.',
    location: 'Sherwood North',
    latitude: 53.2084,
    longitude: -1.0811,
    createdAt: DateTime(2026, 11, 24, 13, 2),
  ),
  _JournalLog(
    id: 'log-08',
    category: SpeciesCategory.fauna,
    photos: const [_kFaunaPhoto],
    commonName: 'Red Fox',
    scientificName: 'Vulpes vulpes',
    description: 'Young fox crossing the path at dusk, paused briefly to '
        'look back at me.',
    location: 'Whispering Pines',
    latitude: 53.2132,
    longitude: -1.0922,
    createdAt: DateTime(2026, 11, 15, 18, 14),
  ),
  _JournalLog(
    id: 'log-09',
    category: SpeciesCategory.fungi,
    photos: const [_kFungiPhoto],
    commonName: 'Chanterelle',
    scientificName: 'Cantharellus cibarius',
    description: 'Golden funnel-shaped mushrooms among moss under oak.',
    location: 'Old Oak Glade',
    latitude: 53.2055,
    longitude: -1.0729,
    createdAt: DateTime(2026, 11, 6, 9, 7),
  ),
  _JournalLog(
    id: 'log-10',
    category: SpeciesCategory.flora,
    photos: const [_kFloraPhoto],
    commonName: 'Bracken',
    scientificName: 'Pteridium aquilinum',
    description: 'Dense stand of bracken turning rust-brown for autumn.',
    location: 'Sherwood North',
    latitude: 53.2079,
    longitude: -1.0820,
    createdAt: DateTime(2026, 10, 28, 15, 36),
  ),
  _JournalLog(
    id: 'log-11',
    category: SpeciesCategory.fauna,
    photos: const [_kFaunaPhoto],
    commonName: 'Green Woodpecker',
    scientificName: 'Picus viridis',
    description: 'Heard its laughing call first, then spotted it feeding on '
        'the grass at the glade edge.',
    location: 'Old Oak Glade',
    latitude: 53.2047,
    longitude: -1.0738,
    createdAt: DateTime(2026, 10, 14, 7, 55),
  ),
  _JournalLog(
    id: 'log-12',
    category: SpeciesCategory.fungi,
    photos: const [_kFungiPhoto],
    commonName: 'Giant Puffball',
    scientificName: 'Calvatia gigantea',
    description: 'Football-sized puffball sitting in the open meadow.',
    location: 'Whispering Pines',
    latitude: 53.2145,
    longitude: -1.0899,
    createdAt: DateTime(2026, 10, 3, 12, 40),
  ),
];

// ═══════════════════════════════════════════════════════════════════
//  FORMAT TANGGAL / WAKTU / KOORDINAT
// ═══════════════════════════════════════════════════════════════════

const _kMonths = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

DateTime _dayOf(DateTime d) => DateTime(d.year, d.month, d.day);

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// "Oct 24, 2023"
String _formatDate(DateTime d) =>
    '${_kMonths[d.month - 1]} ${d.day}, ${d.year}';

/// "09:41"
String _formatTime(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

/// "53.2087° N, 1.0802° W"
String _formatCoordinates(double lat, double lng) =>
    '${lat.abs().toStringAsFixed(4)}° ${lat >= 0 ? 'N' : 'S'}, '
    '${lng.abs().toStringAsFixed(4)}° ${lng >= 0 ? 'E' : 'W'}';

/// Label singkat di tombol Date: "Oct 12 – 18".
String _rangeButtonLabel(DateTimeRange r) {
  final s = r.start;
  final e = r.end;
  if (_sameDay(s, e)) return '${_kMonths[s.month - 1]} ${s.day}';
  if (s.year == e.year && s.month == e.month) {
    return '${_kMonths[s.month - 1]} ${s.day} – ${e.day}';
  }
  if (s.year == e.year) {
    return '${_kMonths[s.month - 1]} ${s.day} – ${_kMonths[e.month - 1]} ${e.day}';
  }
  return '${_formatDate(s)} – ${_formatDate(e)}';
}

/// Label lengkap di footer kalender: "Oct 12 – Oct 18, 2023".
String _rangeFooterLabel(DateTimeRange r) {
  final s = r.start;
  final e = r.end;
  if (_sameDay(s, e)) return _formatDate(s);
  if (s.year == e.year) {
    return '${_kMonths[s.month - 1]} ${s.day} – ${_formatDate(e)}';
  }
  return '${_formatDate(s)} – ${_formatDate(e)}';
}

/// Toast bertema (bukan SnackBar gelap bawaan): hijau untuk sukses, merah
/// untuk error. Gayanya sama dengan toast "Profile updated" di Profile Page.
void _showToast(BuildContext context, String message, {bool isError = false}) {
  final cs = Theme.of(context).colorScheme;
  final tt = Theme.of(context).textTheme;
  final foreground = isError ? cs.onErrorContainer : cs.onPrimaryContainer;

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError ? cs.errorContainer : cs.primaryContainer,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(WsRadius.md),
        ),
        duration: const Duration(seconds: 3),
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: foreground,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: tt.bodyMedium!.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
}

// ═══════════════════════════════════════════════════════════════════
//  MY JOURNAL PAGE
// ═══════════════════════════════════════════════════════════════════

/// Batas log yang bisa di-pin (Profile menampilkan 3 pinned logs).
const _kMaxPinned = 3;

/// Urutan chip filter sesuai mockup. `all` = ketiga kategori aktif.
const _kChipOrder = [
  SpeciesCategory.all,
  SpeciesCategory.flora,
  SpeciesCategory.fauna,
  SpeciesCategory.fungi,
];

/// Halaman My Journal: semua log milik user (grid 2 kolom), dengan filter
/// kategori (FilterChip) dan rentang tanggal (menu kalender).
///
/// Dibuka dari tombol "View More" di bagian Journal pada Profile Page.
/// Menekan kartu membuka bottom sheet detail (setinggi layar dikurangi 72dp) berisi foto, nama,
/// deskripsi, lokasi, waktu, serta aksi pin dan delete.
class MyJournalPage extends StatefulWidget {
  const MyJournalPage({super.key});

  @override
  State<MyJournalPage> createState() => _MyJournalPageState();
}

class _MyJournalPageState extends State<MyJournalPage> {
  // TODO: ambil dari repository/API; log terbaru di atas.
  late List<_JournalLog> _logs = List.of(_kMockLogs)
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  // Kosong = All (tanpa filter kategori).
  Set<SpeciesCategory> _selected = {};
  DateTimeRange? _range;
  _DatePreset? _preset; // null = tanpa filter tanggal

  bool get _allSelected => _selected.isEmpty;

  List<_JournalLog> get _visibleLogs => _logs.where((log) {
        if (_selected.isNotEmpty && !_selected.contains(log.category)) {
          return false;
        }
        final r = _range;
        if (r == null) return true;
        final d = _dayOf(log.createdAt);
        return !d.isBefore(r.start) && !d.isAfter(r.end);
      }).toList();

  void _onChipTapped(SpeciesCategory tapped) {
    setState(() {
      if (tapped == SpeciesCategory.all) {
        _selected = <SpeciesCategory>{}; // All aktif = kategori lain nonaktif
        return;
      }
      final next = {..._selected};
      if (!next.remove(tapped)) next.add(tapped);
      // Tanpa kategori terpilih (atau ketiganya) = tanpa filter → All.
      _selected = (next.isEmpty || next.length == 3)
          ? <SpeciesCategory>{}
          : next;
    });
  }

  /// Mengembalikan false (tanpa mengubah apa pun) jika pin ditolak karena
  /// sudah ada [_kMaxPinned] log yang di-pin.
  bool _setPinned(String id, bool pinned) {
    if (pinned && _logs.where((log) => log.pinned).length >= _kMaxPinned) {
      return false;
    }
    // TODO: simpan status pin ke repository/API (Profile menampilkan pinned logs).
    setState(() {
      _logs = [
        for (final log in _logs)
          log.id == id ? log.copyWith(pinned: pinned) : log,
      ];
    });
    return true;
  }

  void _deleteLog(String id) {
    // TODO: hapus log (dan fotonya) di repository/API.
    setState(() => _logs = _logs.where((log) => log.id != id).toList());
    _showToast(context, 'Log deleted');
  }

  void _showDetail(_JournalLog log) {
    // M3: sheet modal naik sampai 72dp di bawah tepi atas layar.
    final height = MediaQuery.sizeOf(context).height - 72;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      constraints: BoxConstraints(minHeight: height, maxHeight: height),
      builder: (sheetContext) => _LogDetailSheet(
        log: log,
        onPinChanged: (pinned) => _setPinned(log.id, pinned),
        onDelete: () => _deleteLog(log.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    final visible = _visibleLogs;
    final total = _logs.length;
    final isFiltered = !_allSelected || _range != null;
    final noun = total == 1 ? 'log' : 'logs';
    final countLabel =
        isFiltered ? '${visible.length} of $total $noun' : '$total $noun';

    return Scaffold(
      // Warna, tinggi bayangan, dan gaya judul berasal dari appBarTheme.
      appBar: AppBar(
        toolbarHeight: 64,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          tooltip: 'Kembali',
          icon: const Icon(Icons.chevron_left, size: 30),
        ),
        title: const Text('My Journal'),
      ),
      body: Column(
        children: [
          // ── Jumlah log + tombol Date
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    countLabel,
                    style: tt.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w600,
                      color: cs.onSurface,
                    ),
                  ),
                ),
                _DateRangeMenu(
                  preset: _preset,
                  range: _range,
                  initialFocusedDay: DateTime.now(),
                  onChanged: (preset, range) => setState(() {
                    _preset = preset;
                    _range = range;
                  }),
                ),
              ],
            ),
          ),

          // ── Filter kategori (All, Flora, Fauna, Fungi)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                for (var i = 0; i < _kChipOrder.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: _CategoryFilterChip(
                      category: _kChipOrder[i],
                      selected: _kChipOrder[i] == SpeciesCategory.all
                          ? _allSelected
                          : _selected.contains(_kChipOrder[i]),
                      onTap: () => _onChipTapped(_kChipOrder[i]),
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ── Grid log (maks. 2 kartu per baris)
          Expanded(
            child: visible.isEmpty
                ? Center(
                    child: Text(
                      'No logs found',
                      style: tt.bodyLarge!.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  )
                : GridView.builder(
                    padding: EdgeInsets.fromLTRB(
                      16,
                      2,
                      16,
                      16 + MediaQuery.paddingOf(context).bottom,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.68,
                    ),
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final log = visible[index];
                      final card = DiscoveryCard(
                        key: ValueKey(log.id),
                        size: DiscoveryCardSize.compact,
                        category: log.category.label,
                        imageUrl: log.photos.first,
                        title: log.commonName,
                        chipPosition: DiscoveryChipPosition.topRight,
                        details: [
                          DiscoveryDetail(
                            icon: Icons.calendar_today_outlined,
                            text: _formatDate(log.createdAt),
                          ),
                          DiscoveryDetail(
                            icon: Icons.location_on_outlined,
                            text: log.location,
                          ),
                        ],
                        onTap: () {
                          debugPrint('card tapped: ${log.id}');
                          _showDetail(log);
                        },
                      );

                      return Stack(
                        key: ValueKey('cell-${log.id}'),
                        fit: StackFit.expand,
                        children: [
                          card,
                          // Indikator log yang di-pin (tidak menangkap tap).
                          if (log.pinned)
                            const Positioned(
                              top: 8,
                              left: 8,
                              child: IgnorePointer(child: _PinnedBadge()),
                            ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  FILTER KATEGORI (FilterChip)
//  Terpilih = terisi penuh warna kategori + centang di kanan label.
// ═══════════════════════════════════════════════════════════════════

class _CategoryFilterChip extends StatelessWidget {
  const _CategoryFilterChip({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final SpeciesCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    // Warna sama dengan badge kategori di kartu (All memakai warna utama).
    final color = category == SpeciesCategory.all
        ? cs.primary
        : discoveryCategoryColor(category.label, cs, context.wsBrand);
    final foreground = selected ? cs.onPrimary : cs.onSurface;

    return SizedBox(
      height: 40,
      child: FilterChip(
        selected: selected,
        onSelected: (_) => onTap(),
        showCheckmark: false, // centang kustom di kanan label
        backgroundColor: Colors.transparent,
        selectedColor: color,
        surfaceTintColor: Colors.transparent,
        side: selected ? BorderSide.none : BorderSide(color: cs.outline),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(WsRadius.sm),
        ),
        // Kunci perbaikan overflow: nolkan padding bawaan chip.
        padding: EdgeInsets.zero,
        labelPadding: const EdgeInsets.symmetric(horizontal: 6),
        visualDensity: VisualDensity.compact,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        label: Center(
          // Mengecil otomatis jika "Flora ✓" tidak muat di lebar chip.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  category.label,
                  maxLines: 1,
                  style: tt.labelLarge!.copyWith(
                    color: foreground,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                if (selected) ...[
                  const SizedBox(width: 4),
                  Icon(Icons.check, size: 16, color: foreground),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  INDIKATOR PIN (kiri atas kartu log yang sedang di-pin)
// ═══════════════════════════════════════════════════════════════════

class _PinnedBadge extends StatelessWidget {
  const _PinnedBadge();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: cs.surfaceContainerLowest,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.push_pin, size: 16, color: cs.primary),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  FILTER TANGGAL: tombol Date + menu kalender mini (MenuAnchor)
// ═══════════════════════════════════════════════════════════════════

/// Pilihan cepat pada menu Date. Hanya [custom] yang membuka kalender.
enum _DatePreset {
  today('Today'),
  yesterday('Yesterday'),
  thisWeek('This Week'),
  thisMonth('This Month'),
  custom('Custom Range');

  const _DatePreset(this.label);
  final String label;
}

/// Rentang tanggal untuk preset cepat (minggu dimulai Minggu, sama dengan
/// kalender; berakhir hari ini karena tidak ada log di masa depan).
DateTimeRange _rangeForPreset(_DatePreset preset, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  switch (preset) {
    case _DatePreset.today:
      return DateTimeRange(start: today, end: today);
    case _DatePreset.yesterday:
      final y = DateTime(now.year, now.month, now.day - 1);
      return DateTimeRange(start: y, end: y);
    case _DatePreset.thisWeek:
      return DateTimeRange(
        start: DateTime(now.year, now.month, now.day - (now.weekday % 7)),
        end: today,
      );
    case _DatePreset.thisMonth:
      return DateTimeRange(start: DateTime(now.year, now.month, 1), end: today);
    case _DatePreset.custom:
      return DateTimeRange(start: today, end: today);
  }
}

class _DateRangeMenu extends StatelessWidget {
  const _DateRangeMenu({
    required this.preset,
    required this.range,
    required this.initialFocusedDay,
    required this.onChanged,
  });

  /// Pilihan yang sedang aktif (diberi tanda centang); null = tanpa filter.
  final _DatePreset? preset;
  final DateTimeRange? range;

  /// Bulan yang tampil saat kalender dibuka tanpa rentang terpilih.
  final DateTime initialFocusedDay;
  final void Function(_DatePreset? preset, DateTimeRange? range) onChanged;

  /// Popover tepat di bawah tombol Date, rapat ke tepi kanan layar. Dipakai
  /// bersama oleh menu pilihan cepat dan kalender supaya posisi dan lebarnya
  /// identik. Memakai showDialog (bukan MenuAnchor) karena TableCalendar tidak
  /// kompatibel dengan panel menu (intrinsic size) dan barrier dialog
  /// selalu bisa ditutup dengan menekan area luar.
  Future<void> _showPopover(BuildContext context, WidgetBuilder contentBuilder) {
    final cs = Theme.of(context).colorScheme;
    final box = context.findRenderObject() as RenderBox;
    final buttonBottom =
        box.localToGlobal(Offset(0, box.size.height)).dy;

    return showDialog<void>(
      context: context,
      barrierColor: Colors.transparent,
      builder: (dialogContext) => Stack(
        children: [
          Positioned(
            top: buttonBottom + 8,
            right: 16,
            width: 312,
            child: Material(
              color: cs.surfaceContainerLowest,
              elevation: 6,
              shadowColor: cs.shadow,
              surfaceTintColor: Colors.transparent,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: const BorderRadius.all(WsRadius.lg),
                side: BorderSide(color: cs.outlineVariant),
              ),
              child: contentBuilder(dialogContext),
            ),
          ),
        ],
      ),
    );
  }

  /// Menu pilihan cepat (Today … Custom Range).
  Future<void> _openPresetMenu(BuildContext context) {
    final now = DateTime.now();

    return _showPopover(
      context,
      (dialogContext) => _DatePresetList(
        selected: preset,
        now: now,
        onSelected: (item) {
          Navigator.of(dialogContext).pop();
          if (item == _DatePreset.custom) {
            // Kalender muncul di posisi yang sama dengan menu ini.
            if (context.mounted) _openCalendar(context);
          } else if (item == preset) {
            // Menekan pilihan yang sedang aktif = hapus filter.
            onChanged(null, null);
          } else {
            onChanged(item, _rangeForPreset(item, now));
          }
        },
      ),
    );
  }

  /// Kalender rentang tanggal; hanya dibuka lewat Custom Range.
  Future<void> _openCalendar(BuildContext context) {
    final current = range;

    return _showPopover(
      context,
      (_) => _RangeCalendar(
        initialRange: current,
        initialFocusedDay: current?.start ?? initialFocusedDay,
        onChanged: (r) => onChanged(r == null ? null : _DatePreset.custom, r),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final selectedRange = range;
    final selectedPreset = preset;

    final labelStyle = tt.bodyLarge!.copyWith(fontWeight: FontWeight.w600);
    // Tinggi 40dp (sama dengan chip kategori) agar area tap x bisa penuh.
    final buttonStyle = FilledButton.styleFrom(
      minimumSize: const Size(0, 40),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      textStyle: labelStyle,
    );
    // Saat filter aktif, sisi kanan dikosongkan untuk area tap x.
    final activeStyle = FilledButton.styleFrom(
      minimumSize: const Size(0, 40),
      padding: const EdgeInsets.only(left: 16),
      textStyle: labelStyle,
    );

    // Belum ada filter: tombol tonal "Date".
    if (selectedRange == null) {
      return FilledButton.tonalIcon(
        onPressed: () => _openPresetMenu(context),
        style: buttonStyle,
        icon: const Icon(Icons.calendar_today_outlined, size: 20),
        label: const Text('Date'),
      );
    }

    // Preset cepat menampilkan namanya; Custom Range menampilkan tanggalnya.
    final buttonLabel =
        (selectedPreset == null || selectedPreset == _DatePreset.custom)
            ? _rangeButtonLabel(selectedRange)
            : selectedPreset.label;

    // Ada filter: tombol terisi + ikon x untuk menghapus filter.
    return FilledButton(
      onPressed: () => _openPresetMenu(context),
      style: activeStyle,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.calendar_today_outlined, size: 20),
          const SizedBox(width: 8),
          Text(buttonLabel),
          const SizedBox(width: 4),
          Tooltip(
            message: 'Clear date filter',
            child: InkWell(
              onTap: () => onChanged(null, null),
              customBorder: const CircleBorder(),
              child: const SizedBox(
                width: 40,
                height: 40,
                child: Center(child: Icon(Icons.close, size: 20)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Isi popover pilihan cepat: judul + subtitle tanggal, centang di kanan
/// untuk pilihan yang aktif.
class _DatePresetList extends StatelessWidget {
  const _DatePresetList({
    required this.selected,
    required this.now,
    required this.onSelected,
  });

  final _DatePreset? selected;
  final DateTime now;
  final ValueChanged<_DatePreset> onSelected;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final item in _DatePreset.values)
            Semantics(
              button: true,
              selected: item == selected,
              child: InkWell(
                onTap: () => onSelected(item),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 56),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.label,
                                style: tt.bodyLarge!.copyWith(
                                  fontWeight: item == selected
                                      ? FontWeight.w700
                                      : FontWeight.w400,
                                  color: item == selected
                                      ? cs.primary
                                      : cs.onSurface,
                                ),
                              ),
                              // Subtitle tanggal; Custom Range tidak punya.
                              if (item != _DatePreset.custom)
                                Text(
                                  _rangeButtonLabel(_rangeForPreset(item, now)),
                                  style: tt.bodySmall!.copyWith(
                                    color: cs.onSurfaceVariant,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        if (item == selected)
                          Icon(Icons.check, size: 24, color: cs.primary),
                      ],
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

/// Kalender mini dengan pilihan rentang (ketuk tanggal awal, lalu akhir).
/// Perubahan langsung diteruskan ke [onChanged] sehingga daftar log ikut
/// berubah saat menu masih terbuka.
class _RangeCalendar extends StatefulWidget {
  const _RangeCalendar({
    required this.initialRange,
    required this.initialFocusedDay,
    required this.onChanged,
  });

  final DateTimeRange? initialRange;
  final DateTime initialFocusedDay;
  final ValueChanged<DateTimeRange?> onChanged;

  @override
  State<_RangeCalendar> createState() => _RangeCalendarState();
}

class _RangeCalendarState extends State<_RangeCalendar> {
  DateTime? _start;
  DateTime? _end;
  late DateTime _focusedDay = widget.initialFocusedDay;

  @override
  void initState() {
    super.initState();
    _start = widget.initialRange?.start;
    _end = widget.initialRange?.end;
  }

  /// Rentang yang sedang dipilih; baru satu ketukan = satu hari.
  DateTimeRange? get _current {
    final start = _start;
    if (start == null) return null;
    return DateTimeRange(start: _dayOf(start), end: _dayOf(_end ?? start));
  }

  void _onRangeSelected(DateTime? start, DateTime? end, DateTime focusedDay) {
    setState(() {
      _start = start;
      _end = end;
      _focusedDay = focusedDay;
    });
    widget.onChanged(_current);
  }

  void _clear() {
    setState(() {
      _start = null;
      _end = null;
    });
    widget.onChanged(null);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final current = _current;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: TableCalendar(
            locale: 'en_US',
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.now(),
            focusedDay: _focusedDay,
            rangeStartDay: _start,
            rangeEndDay: _end,
            rangeSelectionMode: RangeSelectionMode.toggledOn,
            onRangeSelected: _onRangeSelected,
            onPageChanged: (focusedDay) => _focusedDay = focusedDay,
            startingDayOfWeek: StartingDayOfWeek.sunday,
            availableCalendarFormats: const {CalendarFormat.month: 'Month'},
            availableGestures: AvailableGestures.horizontalSwipe,
            rowHeight: 40,
            daysOfWeekHeight: 28,
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              headerPadding: const EdgeInsets.symmetric(vertical: 12),
              titleTextStyle: tt.titleLarge!.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
              leftChevronIcon:
                  Icon(Icons.chevron_left, color: cs.onSurfaceVariant),
              rightChevronIcon:
                  Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
            ),
            calendarBuilders: CalendarBuilders(
              // Huruf tunggal: S M T W T F S.
              dowBuilder: (context, day) => Center(
                child: Text('SMTWTFS'[day.weekday % 7], style: tt.bodySmall),
              ),
            ),
            calendarStyle: CalendarStyle(
              outsideDaysVisible: false,
              isTodayHighlighted: false,
              cellMargin: const EdgeInsets.all(2),
              defaultTextStyle: tt.bodyLarge!,
              weekendTextStyle: tt.bodyLarge!,
              disabledTextStyle: tt.bodyLarge!.copyWith(
                color: cs.onSurface.withAlpha(0x61),
              ),
              rangeHighlightColor: cs.primaryContainer,
              rangeStartDecoration: BoxDecoration(
                color: cs.primary,
                shape: BoxShape.circle,
              ),
              rangeEndDecoration: BoxDecoration(
                color: cs.primary,
                shape: BoxShape.circle,
              ),
              rangeStartTextStyle: tt.bodyLarge!.copyWith(
                color: cs.onPrimary,
                fontWeight: FontWeight.w700,
              ),
              rangeEndTextStyle: tt.bodyLarge!.copyWith(
                color: cs.onPrimary,
                fontWeight: FontWeight.w700,
              ),
              withinRangeDecoration:
                  const BoxDecoration(shape: BoxShape.circle),
              withinRangeTextStyle: tt.bodyLarge!.copyWith(
                color: cs.onPrimaryContainer,
              ),
            ),
          ),
        ),
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 12, 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  current == null
                      ? 'Select a date range'
                      : _rangeFooterLabel(current),
                  style: tt.bodyLarge!.copyWith(
                    fontWeight:
                        current == null ? FontWeight.w400 : FontWeight.w600,
                    color:
                        current == null ? cs.onSurfaceVariant : cs.onSurface,
                  ),
                ),
              ),
              TextButton(
                onPressed: current == null ? null : _clear,
                child: Text(
                  'Clear',
                  style: tt.labelLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    color: current == null
                        ? cs.onSurface.withAlpha(0x61)
                        : cs.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  BOTTOM SHEET DETAIL LOG (hampir penuh, sisakan 72dp di atas)
// ═══════════════════════════════════════════════════════════════════

class _LogDetailSheet extends StatefulWidget {
  const _LogDetailSheet({
    required this.log,
    required this.onPinChanged,
    required this.onDelete,
  });

  final _JournalLog log;

  /// Mengembalikan false jika perubahan pin ditolak (batas pin tercapai).
  final bool Function(bool pinned) onPinChanged;
  final VoidCallback onDelete;

  @override
  State<_LogDetailSheet> createState() => _LogDetailSheetState();
}

class _LogDetailSheetState extends State<_LogDetailSheet> {
  late bool _pinned = widget.log.pinned;

  void _togglePin() {
    final next = !_pinned;
    if (!widget.onPinChanged(next)) {
      _showToast(
        context,
        'You can pin up to $_kMaxPinned logs. Unpin one first.',
        isError: true,
      );
      return;
    }
    setState(() => _pinned = next);
  }

  Future<void> _confirmDelete() async {
    final cs = Theme.of(context).colorScheme;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this log?'),
        content: Text(
          '“${widget.log.commonName}” and its photos will be permanently '
          'removed from your journal. This cannot be undone.',
        ),
        actions: [
          // Outline sama untuk kedua tombol (cs.outline, seperti chip lain)
          // agar jelas terbaca sebagai tombol.
          OutlinedButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: cs.outline),
            ),
            child: const Text('Keep'),
          ),
          OutlinedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: OutlinedButton.styleFrom(
              foregroundColor: cs.error,
              side: BorderSide(color: cs.outline),
            ),
            child: const Text(
              'Delete',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      Navigator.of(context).pop(); // tutup sheet
      widget.onDelete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final log = widget.log;
    final user = context.currentUser;

    // Scaffold sendiri supaya toast (mis. batas pin) tampil di atas sheet dan
    // bukan tertutup olehnya. Baris aksi ada di bottomNavigationBar sehingga
    // toast mengambang tepat di atasnya.
    return Scaffold(
      backgroundColor: Colors.transparent,
      // Foto 3:4 di atas; nama, user, dan detail di bawahnya (geser untuk
      // melihat sisanya).
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PhotoCarousel(photos: log.photos, category: log.category),
            const SizedBox(height: 10),

            // Nama biasa + nama ilmiah
            Text(
              log.commonName,
              style: tt.titleLarge!.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              log.scientificName,
              style: tt.bodyMedium!.copyWith(
                fontStyle: FontStyle.italic,
                color: cs.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),

            // Posted by
            Row(
              children: [
                const UserAvatar(size: UserAvatarSize.small),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Posted by',
                        style: tt.bodyMedium!.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                      VerifiedName(
                        name: user.name,
                        isVerified: user.isVerified,
                        fontSize: 16,
                        iconSize: 18,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Deskripsi
            Text(
              log.description,
              style: tt.bodyLarge!.copyWith(height: 1.4),
            ),
            const SizedBox(height: 10),

            // Lokasi, tanggal, dan jam
            _InfoCard(log: log),
          ],
        ),
      ),

      // Aksi: pin / unpin dan delete (selalu terlihat)
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          8,
          8,
          12 + MediaQuery.paddingOf(context).bottom,
        ),
        child: Row(
          children: [
            _PinChip(pinned: _pinned, onPressed: _togglePin),
            const Spacer(),
            IconButton(
              onPressed: _confirmDelete,
              tooltip: 'Delete log',
              icon: Icon(Icons.delete_outline, color: cs.error),
            ),
          ],
        ),
      ),
    );
  }
}

/// Chip aksi pin. Belum di-pin: outline "Pin to profile". Sudah di-pin:
/// terisi "Pinned"; ditekan lagi untuk melepas pin.
class _PinChip extends StatelessWidget {
  const _PinChip({required this.pinned, required this.onPressed});

  final bool pinned;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    final foreground = pinned ? cs.onPrimaryContainer : cs.onSurface;

    return ActionChip(
      onPressed: onPressed,
      avatar: Icon(
        pinned ? Icons.push_pin : Icons.push_pin_outlined,
        size: 18,
        color: foreground,
      ),
      label: Text(
        pinned ? 'Pinned' : 'Pin to profile',
        style: tt.labelLarge!.copyWith(
          color: foreground,
          fontWeight: FontWeight.w500,
        ),
      ),
      backgroundColor: pinned ? cs.primaryContainer : Colors.transparent,
      side: pinned ? BorderSide.none : BorderSide(color: cs.outline),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(WsRadius.sm),
      ),
    );
  }
}

/// Foto log (geser kiri/kanan) dengan badge kategori dan indikator halaman.
class _PhotoCarousel extends StatefulWidget {
  const _PhotoCarousel({required this.photos, required this.category});

  final List<String> photos;
  final SpeciesCategory category;

  @override
  State<_PhotoCarousel> createState() => _PhotoCarouselState();
}

class _PhotoCarouselState extends State<_PhotoCarousel> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final onImage = cs.surfaceContainerLowest; // putih, di atas foto
    final count = widget.photos.length;

    return ClipRRect(
      borderRadius: const BorderRadius.all(WsRadius.lg),
      child: AspectRatio(
        aspectRatio: 3 / 4, // sama dengan frame kamera (portrait 3:4)
        child: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              itemCount: count,
              onPageChanged: (page) => setState(() => _page = page),
              // Semua foto 4:3 = pas dengan bingkai, tidak ada yang terpotong.
              itemBuilder: (context, index) => ColoredBox(
                color: cs.surfaceContainer,
                child: Image.network(
                  widget.photos[index],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) => Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: cs.outline,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 12,
              left: 12,
              child: DiscoveryCategoryBadge(
                category: widget.category.label,
                fontSize: 12,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              ),
            ),
            if (count > 1)
              Positioned(
                bottom: 12,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < count; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: i == _page ? 20 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color:
                              i == _page ? onImage : onImage.withAlpha(0x99),
                          borderRadius: const BorderRadius.all(WsRadius.pill),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Kartu info: lokasi (nama + koordinat), lalu tanggal dan jam.
class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.log});

  final _JournalLog log;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLowest,
        borderRadius: const BorderRadius.all(WsRadius.lg),
        border: Border.all(color: cs.outlineVariant),
        boxShadow: WsShadow.card(context),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.location_on_outlined, color: cs.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Location',
                      style: tt.bodyMedium!.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      log.location,
                      style: tt.bodyLarge!.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _formatCoordinates(log.latitude, log.longitude),
                      style: tt.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 16),
          Row(
            children: [
              Expanded(
                child: _DateTimeCell(
                  icon: Icons.calendar_today_outlined,
                  label: 'Date',
                  value: _formatDate(log.createdAt),
                ),
              ),
              Expanded(
                child: _DateTimeCell(
                  icon: Icons.schedule,
                  label: 'Time',
                  value: _formatTime(log.createdAt),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DateTimeCell extends StatelessWidget {
  const _DateTimeCell({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: cs.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: tt.bodyMedium!.copyWith(color: cs.onSurfaceVariant),
              ),
              Text(value, style: tt.bodyLarge!.copyWith(fontSize: 18)),
            ],
          ),
        ),
      ],
    );
  }
}