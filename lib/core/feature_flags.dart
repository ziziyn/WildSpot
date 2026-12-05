/// Saklar fitur yang UI-nya sudah ada tetapi backend-nya belum siap.
///
/// Satu tempat untuk menyembunyikan menu sebelum rilis tanpa menghapus kode.
/// Nilai `true` = ditampilkan (untuk demo). Ganti ke `false` jika backend
/// fitur tersebut belum tersedia saat rilis.
abstract final class FeatureFlags {
  /// Account › Security › Logged-in devices.
  static const loggedInDevices = true;
}
