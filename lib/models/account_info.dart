import 'package:flutter/foundation.dart';

/// Data login & keamanan akun. Dipisah dari [UserProfile] karena profil
/// (nama, foto, bio) adalah data publik, sedangkan ini data akun pribadi.
@immutable
class AccountInfo {
  const AccountInfo({
    required this.email,
    required this.isEmailVerified,
    required this.passwordChangedAt,
    required this.isGoogleConnected,
    required this.loggedInDevices,
    required this.observationCount,
    required this.badgeCount,
  });

  final String email;
  final bool isEmailVerified;
  final DateTime passwordChangedAt;
  final bool isGoogleConnected;

  /// Nama perangkat yang sedang login, perangkat ini paling depan.
  final List<String> loggedInDevices;

  /// Dipakai di dialog Delete account agar pengguna tahu apa yang hilang.
  final int observationCount;
  final int badgeCount;

  /// Data contoh. TODO: ganti dengan data dari auth/API setelah login.
  static final demo = AccountInfo(
    email: 'alex.ranger@example.com',
    isEmailVerified: true,
    passwordChangedAt: DateTime(2026, 9, 2),
    isGoogleConnected: true,
    loggedInDevices: const ['this phone', 'Chrome'],
    observationCount: 142,
    badgeCount: 12,
  );
}
