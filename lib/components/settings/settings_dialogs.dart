import 'package:flutter/material.dart';

/// Dialog konfirmasi bersama untuk sub-halaman Settings.
///
/// - Judul memakai `titleLarge` ukuran 20, sama dengan dialog Log Out di
///   Settings, supaya semua dialog di area Settings konsisten.
/// - Label tombol berupa kata kerja spesifik (bukan Yes/No).
/// - [destructive] mewarnai ikon dan tombol konfirmasi dengan `error`.
///
/// Mengembalikan `true` hanya jika tombol konfirmasi ditekan; batal, back,
/// atau tap di luar dialog mengembalikan `false`.
Future<bool> showSettingsConfirmDialog(
  BuildContext context, {
  required String title,
  required Widget content,
  required String confirmLabel,
  String cancelLabel = 'Cancel',
  IconData? icon,
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final cs = Theme.of(ctx).colorScheme;
      final tt = Theme.of(ctx).textTheme;
      return AlertDialog(
        icon: icon == null
            ? null
            : Icon(icon, color: destructive ? cs.error : cs.secondary),
        title: Text(title, style: tt.titleLarge?.copyWith(fontSize: 20)),
        content: DefaultTextStyle.merge(
          style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
          child: content,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(cancelLabel),
          ),
          TextButton(
            style: destructive
                ? TextButton.styleFrom(foregroundColor: cs.error)
                : null,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(confirmLabel),
          ),
        ],
      );
    },
  );
  return result ?? false;
}

/// Satu opsi di [showChoiceDialog].
class ChoiceOption<T> {
  const ChoiceOption(this.value, this.label, [this.description]);

  final T value;
  final String label;
  final String? description;
}

/// Dialog pilihan tunggal (simple dialog Material 3): memilih opsi langsung
/// menutup dialog dan mengembalikan nilainya, tanpa tombol OK.
/// Tap di luar dialog atau back mengembalikan `null` (tidak ada perubahan).
Future<T?> showChoiceDialog<T>(
  BuildContext context, {
  required String title,
  required List<ChoiceOption<T>> options,
  required T selected,
}) {
  return showDialog<T>(
    context: context,
    builder: (ctx) {
      final cs = Theme.of(ctx).colorScheme;
      final tt = Theme.of(ctx).textTheme;
      return AlertDialog(
        title: Text(title, style: tt.titleLarge?.copyWith(fontSize: 20)),
        contentPadding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
        content: RadioGroup<T>(
          groupValue: selected,
          onChanged: (v) => Navigator.pop(ctx, v),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final o in options)
                RadioListTile<T>(
                  value: o.value,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  title: Text(o.label, style: tt.bodyLarge),
                  subtitle: o.description == null
                      ? null
                      : Text(
                          o.description!,
                          style: tt.bodySmall
                              ?.copyWith(color: cs.onSurfaceVariant),
                        ),
                ),
            ],
          ),
        ),
      );
    },
  );
}
