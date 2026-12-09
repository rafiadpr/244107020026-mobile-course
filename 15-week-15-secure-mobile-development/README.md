# 1. OWASP Mobile Top 10 dan threat modeling

[threat-model.md](docs/threat-model.md)

ada lima aset Campus Notify beserta ancaman, kontrol keamanan, dan risiko awalnya. Hasilnya saya catat di tabel threat model

# 2. Secure storage dan manajemen kredensial

[Penyimpanan session token](campus_notify/lib/features/auth/data/datasources/token_store.dart)

[Layanan FCM](campus_notify/lib/features/announcements/data/datasources/push_service.dart)

[Hasil demo](docs/security-review.md)

Saya menyimpan session token di `FlutterSecureStorage` dan menghapus kedua session token saat user keluar. Halaman debug FCM hanya menampilkan status token dan layanan FCM tidak menampilkan token ke log

# 3. Manajemen secrets dan konfigurasi

[Konfigurasi API](campus_notify/lib/data/api_config.dart)

[Aturan Git](.gitignore)

[Pemindaian secrets di CI](../.github/workflows/week15-secret-scan.yml)

`--dart-define=API_BASE_URL=...` memasukkan link HTTPS dari backend saat build. Git mengabaikan konfigurasi lokal dan keystore, lalu Gitleaks mengecek riwayat perubahan minggu 15 di CI

# 4. Keamanan API dan certificate pinning

[Konfigurasi Android](campus_notify/android/app/src/main/res/xml/network_security_config.xml)

[Certificate pinning Dio](campus_notify/lib/data/api_tls_io.dart)

[Hasil verifikasi](docs/security-review.md#verifikasi-certificate-pinning)

Saya membatasi koneksi API ke alamat HTTPS yang dikonfigurasi dan memasang CA uji utama serta cadangan di Dio. Uji lokal menerima kedua CA tersebut dan menolak sertifikat dari CA lain.

# 5. Hardening build dan rantai pasok

[Konfigurasi rilis Android](campus_notify/android/app/build.gradle.kts)

[Hasil pemeriksaan rilis dan dependensi](docs/security-review.md#hardening-build-dan-rantai-pasok)

[Audit dependensi di CI](../.github/workflows/week15-secret-scan.yml)

Saya membuat APK dan AAB rilis dengan obfuscation serta menyimpan simbolnya di folder terpisah. Saya memeriksa manifest APK dan menambahkan audit `pubspec.lock` dengan OSV-Scanner ke CI.

# 6. Privasi, minimisasi data, dan kepatuhan

[Perlindungan layar login](campus_notify/lib/features/auth/presentation/pages/login_page.dart)

[Log debug](campus_notify/lib/core/debug_log.dart)

[Tinjauan privasi](docs/security-review.md#tinjauan-privasi)

Saya membatasi screenshot pada halaman login Android dan mencatat pesan tetap hanya pada mode debug. Aplikasi juga menghapus salinan token FCM yang disimpan oleh versi sebelumnya.

# Praktikum: security review dan hardening

## Langkah pengerjaan

1. Saya menggunakan [threat model](docs/threat-model.md) untuk memeriksa keamanan aplikasi Campus Notify.
2. Saya membandingkan kode pertemuan 7 dengan pertemuan 15, terutama pada clipboard, log, dan keamanan jaringan.
3. Hasil pemeriksaan dan perbaikan dicatat pada [security review](docs/security-review.md#temuan-praktikum) dan [risk register](docs/risk-register.md).

## Potongan kode

1. [Halaman status FCM](campus_notify/lib/features/announcements/presentation/pages/debug_token_page.dart) hanya menampilkan status tanpa memperlihatkan nilai token.

```dart
Text(
  fcmState.hasToken ? 'Token tersedia' : 'Token belum tersedia',
),
```

2. [Debug log](campus_notify/lib/core/debug_log.dart) hanya berjalan pada mode debug tanpa mencatat data sensitif.

```dart
void logDebugEvent(String event) {
  if (kDebugMode) {
    developer.log(event, name: 'campus_notify');
  }
}
```

3. [AndroidManifest.xml](campus_notify/android/app/src/main/AndroidManifest.xml) digunakan untuk menonaktifkan backup dan memblokir koneksi HTTP.

```xml
android:allowBackup="false"
android:usesCleartextTraffic="false"
android:networkSecurityConfig="@xml/network_security_config"
```

## Hasil praktikum

| Pemeriksaan | Hasil |
| --- | --- |
| Clipboard dan log | Token tidak dapat disalin dan data sensitif tidak tercatat pada log. |
| Jaringan | HTTP diblokir dan sertifikat yang tidak sesuai ditolak. |
| APK rilis | Login, membuka pengumuman, dan logout berhasil. |
| Layar login | `FLAG_SECURE` aktif untuk mencegah screenshot pada halaman login. |

Bukti pengujian disimpan pada bagian sebelumnya

# Testing dan verifikasi keamanan

| Pemeriksaan dari folder `campus_notify` | Hasil |
| --- | --- |
| `flutter test --no-pub --reporter expanded` | Semua 45 tes lulus. |
| `flutter analyze --no-pub` | Tidak ada masalah yang dilaporkan. |

Pengujian meliputi penghapusan token saat logout, pembaruan sesi setelah HTTP 401, penanganan error penyimpanan, dan tampilan status FCM tanpa tombol salin. Hasil pengujian penyimpanan pada emulator dan penolakan sertifikat yang tidak sesuai dicatat pada [security review](docs/security-review.md).
