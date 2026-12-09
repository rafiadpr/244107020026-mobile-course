# Security review Campus Notify

## Demo penyimpanan pada build debug

Pada emulator Android 13, nilai contoh terbaca sebagai teks biasa di `SharedPreferences`. Di `FlutterSecureStorage`, kedua entri token sesi tersimpan tanpa menampilkan nilainya sebagai teks biasa. Setelah keluar dari aplikasi, kedua entri token sesi terhapus.

## Verifikasi certificate pinning

Dio menerima CA utama dan cadangan saat diuji pada server HTTPS lokal. Koneksi ditolak ketika CA berbeda, nama host tidak cocok, atau pin kosong. Login Campus Notify masih memakai simulasi, sehingga otorisasi dan validasi di sisi server belum diuji.

Pengelola Campus Notify memegang tanggung jawab atas pin. CA uji utama berlaku sampai 9 Desember 2027 dan CA cadangan sampai 8 Desember 2028. Untuk rotasi, sertakan CA lama dan CA baru dalam satu rilis aplikasi, pindahkan server ke CA baru setelah rilis terpasang, lalu keluarkan CA lama pada rilis berikutnya.

## Hardening build dan rantai pasok

### Build rilis

Dari folder `campus_notify`, jalankan:

```powershell
flutter pub get
flutter build apk --release --target-platform=android-x64 --obfuscate --split-debug-info=build/symbols/apk
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols/aab
```

Build menghasilkan APK x86_64 (18,8 MB) dan AAB untuk tiga ABI (47,1 MB). Gradle membaca `storeFile`, `keyAlias`, `storePassword`, dan `keyPassword` dari `android/key.properties`. Untuk distribusi, nilai tersebut berasal dari pengelola kunci rilis. Build praktikum memakai kunci uji sementara.

Manifest APK rilis menunjukkan mode debug, backup, dan koneksi HTTP dinonaktifkan. Aplikasi memakai izin jaringan, notifikasi, dan getar. Firebase menambahkan izin untuk menerima pesan dan menjaga perangkat aktif saat memprosesnya. `MainActivity` terbuka untuk peluncur Android, sedangkan *receiver* FCM dan AndroidX yang terbuka dilindungi oleh izin sistem.

`libapp.so` di APK tidak memuat bagian DWARF. Simbol Dart disimpan di `build/symbols/`, dan aturan R8 bawaan menghasilkan peta di `build/app/outputs/mapping/release/mapping.txt`. Pada emulator Android 13, APK rilis berhasil menjalankan login simulasi, membuka Pengumuman #42, dan kembali ke halaman masuk setelah logout.

### Dependensi

`flutter pub deps --style=compact` menampilkan paket dari Flutter SDK dan pub.dev. Lisensi paket langsung dari pub.dev yang diperiksa adalah MIT atau BSD-3-Clause. `flutter pub outdated` menunjukkan enam paket langsung punya versi lebih baru. Saya mempertahankan versi di `pubspec.lock` untuk build ini. Flutter memberi peringatan bahwa `firebase_core` masih memakai Kotlin Gradle Plugin lama.

OSV-Scanner memeriksa 93 paket terkunci dan tidak menemukan kerentanan yang tercatat. Audit yang sama dijalankan lewat GitHub Actions saat berkas minggu 15 berubah.
