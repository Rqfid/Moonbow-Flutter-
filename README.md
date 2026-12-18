# Moonbow (Flutter)

*Not Control. Connection.*

Fase 1 dari penulisan ulang Moonbow ke Flutter: kerangka aplikasi yang bisa dijalankan.

## Isi Fase 1

- Tema Moonbow terang/gelap, token warnanya diambil dari CSS versi web
- Cangkang navigasi: drawer di HP, sidebar di layar lebar
- Halaman Welcome (salinan dari versi web)
- Penyimpanan lokal SQLite berbentuk kunci → JSON, setara localStorage
- Fungsi impor data dari localStorage versi web (`lib/data/legacy_import.dart`)
- Ikon fase bulan (`CustomPainter`) dan kartu kaca (glassmorphism)

Delapan halaman lainnya masih penampung. Dipindahkan satu per satu di fase berikutnya.

## Menjalankan

**Tanpa laptop (GitHub Actions)**

1. Unggah isi folder ini ke repo GitHub.
2. Buka tab Actions, pilih "Build Android", lalu Run workflow.
3. Unduh `moonbow-apk` dari hasil run, lalu pasang di HP.

Kalau build gagal, salin log yang berwarna merah dan kirim ke Claude.

**Dengan laptop**

```
flutter create . --project-name moonbow --org app.moonbow --platforms=android,ios,windows,macos,linux
rm -f test/widget_test.dart
flutter pub get
flutter run
```

## Catatan

- Kode ini belum pernah dijalankan: Flutter tidak bisa dipasang di lingkungan tempat kode ini ditulis. Error pada build pertama itu wajar.
- Font memakai Georgia bila tersedia, selain itu serif bawaan sistem. Font khusus menyusul.
- Build iOS butuh Mac (atau runner macOS) dan akun Apple Developer.
