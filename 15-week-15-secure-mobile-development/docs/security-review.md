# Security review Campus Notify

## Demo penyimpanan pada build debug

Pada emulator Android 13, nilai contoh terbaca sebagai teks biasa di `SharedPreferences`. Di `FlutterSecureStorage`, kedua entri token sesi tersimpan tanpa menampilkan nilainya sebagai teks biasa. Setelah keluar dari aplikasi, kedua entri token sesi terhapus.

## Verifikasi certificate pinning

Dio menerima CA utama dan cadangan saat diuji pada server HTTPS lokal. Koneksi ditolak ketika CA berbeda, nama host tidak cocok, atau pin kosong. Login Campus Notify masih memakai simulasi, sehingga otorisasi dan validasi di sisi server belum diuji.

Pengelola Campus Notify memegang tanggung jawab atas pin. CA uji utama berlaku sampai 9 Desember 2027 dan CA cadangan sampai 8 Desember 2028. Untuk rotasi, sertakan CA lama dan CA baru dalam satu rilis aplikasi, pindahkan server ke CA baru setelah rilis terpasang, lalu keluarkan CA lama pada rilis berikutnya.

## Hardening build dan rantai pasok

### Build rilis

Jalankan perintah berikut dari folder `campus_notify`:

```powershell
flutter pub get
flutter build apk --release --target-platform=android-x64 --obfuscate --split-debug-info=build/symbols/apk
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols/aab
```

Build berhasil menghasilkan APK (18,8 MB) dan AAB (47,1 MB) menggunakan kunci uji sementara. Mode debug, backup, dan koneksi HTTP dinonaktifkan. Simbol Dart disimpan di `build/symbols/`.

Pengujian pada emulator Android 13 menunjukkan bahwa login, halaman pengumuman, dan logout berjalan dengan baik.

### Dependensi

Pemeriksaan menggunakan `flutter pub outdated` menunjukkan enam paket memiliki versi terbaru, tetapi versi yang digunakan tetap mengikuti `pubspec.lock`.

OSV-Scanner memeriksa 93 paket dan tidak menemukan kerentanan yang tercatat. Pemeriksaan juga dilakukan melalui GitHub Actions.

## Tinjauan privasi

Data aplikasi Campus Notify dikelompokkan sebagai berikut:

| Klasifikasi | Data | Penggunaan dan penyimpanan |
| --- | --- | --- |
| Publik | Judul dan isi pengumuman | Ditampilkan pada halaman pengumuman. |
| Internal | Status, platform, dan waktu registrasi | Digunakan untuk registrasi notifikasi. |
| Konfidensial | Email dan kata sandi contoh | Digunakan untuk login simulasi. |
| Terbatas | Token sesi dan token FCM | Token sesi disimpan secara aman dan token FCM dikelola Firebase. |

Data sensitif tidak ditampilkan pada log dan token FCM tidak dapat disalin dari halaman status. `FLAG_SECURE` digunakan pada halaman login untuk mencegah pengambilan screenshot.

## Temuan praktikum

Pemeriksaan dilakukan dengan membandingkan kode Campus Notify pertemuan 7 dan hasil perbaikan pertemuan 15.

| ID | Temuan | Dampak | Kemungkinan | Tingkat | Mitigasi dan status |
| --- | --- | --- | --- | --- | --- |
| SEC-001 | Token FCM dapat disalin ke clipboard. | Token dapat tersebar ke aplikasi lain. | Tinggi | Tinggi | Fitur salin token dihapus. **Diperbaiki.** |
| SEC-002 | Isi notifikasi tercatat pada log. | Data notifikasi dapat terbaca pihak lain. | Tinggi | Tinggi | Pencatatan data sensitif dihapus dan log dibatasi pada mode debug. **Diperbaiki.** |
| SEC-003 | Belum ada penolakan HTTP secara eksplisit dan certificate pinning. | Komunikasi API berisiko tidak aman. | Rendah | Sedang | Mewajibkan HTTPS, memblokir HTTP, dan menerapkan certificate pinning. **Diperbaiki pada aplikasi.** |

Seluruh perbaikan telah diperiksa dan diuji pada pertemuan 15. Keamanan backend belum diuji karena aplikasi masih menggunakan autentikasi simulasi. Risiko yang tersisa dicatat pada [risk register](risk-register.md).