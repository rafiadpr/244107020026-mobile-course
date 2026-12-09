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
