/// Sakelar mode contoh untuk portofolio (`--dart-define=DEMO=true`).
/// Saat aktif, tidak ada inisialisasi Firebase maupun panggilan jaringan.
const bool kDemoMode = bool.fromEnvironment('DEMO');

/// Tanggal acuan data contoh: Selasa, 12 Januari 2027, 09:41.
final DateTime kDemoNow = DateTime(2027, 1, 12, 9, 41);

/// Membaca parameter `?layar=` saat berjalan di web dalam mode contoh.
String getInitialDemoScreen() {
  if (!kDemoMode) return 'intro';
  final layar = Uri.base.queryParameters['layar']?.trim().toLowerCase();
  if (layar == null || layar.isEmpty) return 'intro';
  return layar;
}
