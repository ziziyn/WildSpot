import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_settings.dart';

/// Pemegang pengaturan aplikasi + penyimpanan ke shared_preferences.
/// Polanya sama dengan [UserController] supaya arsitekturnya konsisten.
class SettingsController extends ChangeNotifier {
  SettingsController([this._value = AppSettings.defaults]);

  static const _storageKey = 'app_settings';

  AppSettings _value;

  AppSettings get value => _value;

  /// Memuat pengaturan tersimpan. Data kosong atau rusak → nilai default.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, Object?>) {
        _set(AppSettings.fromJson(decoded));
      }
    } on FormatException {
      // Biarkan default; data rusak akan tertimpa saat update berikutnya.
    }
  }

  /// Mengganti pengaturan, memberi tahu pendengar, lalu menyimpannya.
  Future<void> update(AppSettings next) async {
    if (!_set(next)) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(next.toJson()));
  }

  bool _set(AppSettings next) {
    if (next == _value) return false;
    _value = next;
    notifyListeners();
    return true;
  }
}

/// Menyediakan [SettingsController] ke seluruh pohon widget (taruh di atas
/// `MaterialApp`, sama seperti `UserScope`).
class SettingsScope extends InheritedNotifier<SettingsController> {
  const SettingsScope({
    super.key,
    required SettingsController controller,
    required super.child,
  }) : super(notifier: controller);

  static SettingsController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SettingsScope>();
    assert(scope != null, 'SettingsScope tidak ditemukan di atas context ini.');
    return scope!.notifier!;
  }
}

extension SettingsContext on BuildContext {
  /// Pengaturan aktif. Widget pemanggil rebuild saat nilainya berubah.
  AppSettings get settings => SettingsScope.of(this).value;
}
