/// Status izin lokasi dari sistem operasi.
enum LocationAccess {
  /// Diizinkan saat app dipakai, lokasi presisi (GPS).
  precise,

  /// Diizinkan, tetapi pengguna hanya memberi lokasi perkiraan (Android 12+).
  approximate,

  /// Tidak diizinkan.
  denied,
}

/// Pembungkus izin perangkat agar UI tidak bergantung langsung pada
/// package tertentu dan mudah diuji.
///
/// TODO: implementasi asli memakai package `permission_handler`
/// (Permission.location / Permission.notification + openAppSettings()).
abstract interface class DevicePermissions {
  Future<LocationAccess> location();

  /// `true` jika notifikasi untuk WildSpot diizinkan di pengaturan HP.
  Future<bool> notificationsAllowed();

  /// Membuka halaman pengaturan aplikasi di HP. `false` jika tidak didukung
  /// (mis. di web).
  Future<bool> openAppSettings();

  /// Implementasi yang dipakai app saat ini.
  static DevicePermissions instance = const MockDevicePermissions();
}

/// Implementasi sementara (belum ada akses ke izin asli).
class MockDevicePermissions implements DevicePermissions {
  const MockDevicePermissions({
    this.locationAccess = LocationAccess.precise,
    this.notifications = true,
  });

  final LocationAccess locationAccess;
  final bool notifications;

  @override
  Future<LocationAccess> location() async => locationAccess;

  @override
  Future<bool> notificationsAllowed() async => notifications;

  @override
  Future<bool> openAppSettings() async => false;
}
