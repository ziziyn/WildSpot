import 'package:flutter/widgets.dart';

/// Memanggil [onResume] saat halaman pertama dibuat dan setiap kali app
/// kembali ke foreground. Dipakai halaman yang menampilkan izin sistem,
/// karena pengguna bisa mengubah izin di pengaturan HP lalu kembali.
///
/// Pemakaian: `with WidgetsBindingObserver, RefreshOnResume<MyPage>`.
mixin RefreshOnResume<T extends StatefulWidget>
    on State<T>, WidgetsBindingObserver {
  /// Baca ulang status dari sistem.
  Future<void> onResume();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    onResume();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) onResume();
  }
}
