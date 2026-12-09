# 1. OWASP Mobile Top 10 dan threat modeling

[threat-model.md](docs/threat-model.md)

ada lima aset Campus Notify beserta ancaman, kontrol keamanan, dan risiko awalnya. Hasilnya saya catat di tabel threat model

# 2. Secure storage dan manajemen kredensial

[Penyimpanan session token](campus_notify/lib/features/auth/data/datasources/token_store.dart)

[Layanan FCM](campus_notify/lib/features/announcements/data/datasources/push_service.dart)

[Hasil demo](docs/security-review.md)

Saya menyimpan session token di `FlutterSecureStorage` dan menghapus kedua session token saat user keluar. Halaman debug FCM hanya menampilkan status token dan layanan FCM tidak menampilkan token ke log
