import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

/// Kerangka bersama untuk semua sub-halaman Settings (Account, Privacy,
/// Location, Notifications): AppBar + daftar yang lebarnya dibatasi.
///
/// Ukurannya sama dengan `SettingsPage` (padding 16, maxWidth 600) supaya
/// pindah dari Settings ke sub-halaman tidak terasa "lompat".
class SettingsScaffold extends StatelessWidget {
  const SettingsScaffold({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

/// Satu kelompok pengaturan: subheader (di luar kartu) + satu Card berisi
/// item-item yang dipisah Divider.
class SettingsSection extends StatelessWidget {
  const SettingsSection({
    super.key,
    this.title,
    required this.children,
    this.isFirst = false,
    this.isolated = false,
  });

  /// Null → tanpa subheader (mis. kartu Delete account).
  final String? title;
  final List<Widget> children;

  /// Seksi pertama: jarak atas 0 karena padding ListView sudah 16.
  final bool isFirst;

  /// Aksi krusial yang dipisah: jarak atas 48.
  final bool isolated;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final topGap = isolated ? 48.0 : (isFirst ? 0.0 : 24.0);
    final title = this.title;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title == null)
          SizedBox(height: topGap)
        else
          Padding(
            padding: EdgeInsets.fromLTRB(16, topGap, 16, 8),
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: tt.labelLarge?.copyWith(color: cs.primary),
              ),
            ),
          ),
        Card(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: const BorderRadius.all(WsRadius.lg),
            side: BorderSide(color: cs.outlineVariant),
          ),
          child: Column(
            children: [
              for (var i = 0; i < children.length; i++) ...[
                // indent 56 = padding 16 + ikon 24 + jarak 16 (sejajar teks).
                if (i > 0) const Divider(height: 1, indent: 56, endIndent: 16),
                children[i],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Catatan kecil di bagian bawah halaman, dipisah garis tipis di atasnya.
///
/// [links]: kata di dalam [text] yang dijadikan tautan (warna primary dan
/// bergaris bawah), dipetakan ke aksinya.
class SettingsFootnote extends StatefulWidget {
  const SettingsFootnote({
    super.key,
    required this.text,
    this.links = const {},
  });

  final String text;
  final Map<String, VoidCallback> links;

  @override
  State<SettingsFootnote> createState() => _SettingsFootnoteState();
}

class _SettingsFootnoteState extends State<SettingsFootnote> {
  final _recognizers = <String, TapGestureRecognizer>{};

  @override
  void dispose() {
    for (final r in _recognizers.values) {
      r.dispose();
    }
    super.dispose();
  }

  TapGestureRecognizer _recognizerFor(String word) {
    final r = _recognizers.putIfAbsent(word, TapGestureRecognizer.new);
    r.onTap = widget.links[word];
    return r;
  }

  List<InlineSpan> _spans(TextStyle? linkStyle) {
    final spans = <InlineSpan>[];
    var rest = widget.text;
    while (rest.isNotEmpty) {
      // Tautan berikutnya yang paling awal muncul di sisa teks.
      String? next;
      var at = -1;
      for (final word in widget.links.keys) {
        final i = rest.indexOf(word);
        if (i >= 0 && (at < 0 || i < at)) {
          at = i;
          next = word;
        }
      }
      if (next == null) {
        spans.add(TextSpan(text: rest));
        break;
      }
      if (at > 0) spans.add(TextSpan(text: rest.substring(0, at)));
      spans.add(TextSpan(
        text: next,
        style: linkStyle,
        recognizer: _recognizerFor(next),
      ));
      rest = rest.substring(at + next.length);
    }
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final linkStyle = TextStyle(
      color: cs.primary,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
      decorationColor: cs.primary,
    );

    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text.rich(
              TextSpan(children: _spans(linkStyle)),
              style: tt.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
