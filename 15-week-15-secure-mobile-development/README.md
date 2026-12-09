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
