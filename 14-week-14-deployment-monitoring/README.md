# Tugas 1 : Menyiapkan kandidat rilis beta

1. [Campus Notify](campus_notify/) disalin dari proyek CI pertemuan 13.
2. Versi di [pubspec.yaml](campus_notify/pubspec.yaml) naik dari 1.0.0+1 ke 1.0.1+2. Angka patch naik ke 1 dan nomor build naik ke 2 untuk kandidat beta.

| Pemeriksaan | Hasil |
| --- | --- |
| flutter pub get | Dependensi terpasang |
| dart format --output=none --set-exit-if-changed . | Lulus, 40 berkas diperiksa tanpa perubahan |
| flutter build appbundle --release | Berhasil membuat app-release.aab (51,1 MiB) |
| flutter analyze --fatal-infos | Lulus [Screenshot hasil analisis](screenshots/flutter_analyze.png) |
| flutter test | Semua 65 tes lulus [Screenshot hasil tes](screenshots/flutter_test.png) |

AAB disimpan di campus_notify/build/app/outputs/bundle/release/app-release.aab. Manifest Android mencatat versionName 1.0.1 dan versionCode 2. Folder build/ diabaikan oleh Git.

# Tugas 2 : Mencoba instalasi dan pengujian internal

1. Saya membuat APK rilis Campus Notify versi 1.0.1+2 dengan flutter build apk --release --no-pub dari proyek campus_notify.
2. Saya memasang app-release.apk lewat ADB pada emulator HP Pixel 7 dengan Android 13 (API 33). Instalasi berhasil dan informasi paket menunjukkan versi 1.0.1 dengan nomor build 2.

| Langkah uji | Hasil yang diharapkan | Hasil uji |
| --- | --- | --- |
| Buka aplikasi setelah instalasi | Halaman masuk tampil | Halaman masuk tampil |
| Tekan **Masuk** dengan akun contoh | Beranda tampil | Beranda tampil |
| Pilih **Buka Pengumuman #42** | Detail pengumuman terbuka | Judul dan isi Pengumuman #42 tampil |
| Pilih **Kembali ke Halaman Utama**, lalu tekan ikon keluar | Aplikasi kembali ke beranda, lalu ke halaman masuk | Kedua halaman tampil sesuai urutan |

Demonstrasi ini terbatas pada pemasangan APK di satu emulator dan pengujian mandiri dengan akun contoh.

![Beranda Campus Notify setelah masuk dengan akun contoh](screenshots/tugas_2_beranda.png)

![Detail Pengumuman #42 di emulator Pixel 7](screenshots/tugas_2_pengumuman.png)

# Tugas 3 : Menambahkan Crashlytics dan Analytics

1. Paket firebase_crashlytics dan firebase_analytics ditambahkan ke Campus Notify. Konfigurasi com.example.campus_notify diunduh dari proyek Firebase pertemuan 6 dan disimpan di campus_notify/android/app/google-services.json. Git mengabaikan berkas ini.
2. Setelah Firebase aktif, [main.dart](campus_notify/lib/main.dart) memasang penangan kesalahan Flutter dan kesalahan asinkron untuk Crashlytics pada Android.
3. Saat tombol **Buka Pengumuman #42** ditekan, [home_page.dart](campus_notify/lib/pages/home_page.dart) mencatat event announcement_opened dengan screen_name bernilai home. Parameter itu menandai halaman asal tombol. Event ini hanya mengirim nilai tetap tersebut.

Build uji memakai flutter build apk --debug --dart-define=CRASHLYTICS_TEST=true. Opsi tersebut mencatat satu nonfatal dengan pesan Uji Crashlytics Pertemuan 14 setiap kali aplikasi dibuka.

Pengujian memakai Campus Notify 1.0.1+2 pada emulator HP Pixel 7.

| Pemeriksaan | Hasil |
| --- | --- |
| Crashlytics | Logcat menampilkan pesan kesalahan nonfatal uji. Setelah aplikasi dibuka ulang, SDK memasukkan laporan ke antrean pengiriman. |
| Analytics | Logcat mencatat announcement_opened dengan screen_name=home. API Firebase mengonfirmasi bahwa aliran data Android terhubung ke Google Analytics. |

Verifikasi Firebase Console terhambat akses browser. Bukti uji di atas berasal dari Logcat dan API Firebase.

# Tugas dan refleksi

## Refleksi

1. Bukti apa yang diperlukan sebelum memperluas distribusi beta?

Saya perlu tahu versi dan nomor build yang diuji, hasil analisis dan tes, serta hasil uji dari tester. Saya juga perlu melihat laporan Crashlytics dan event Analytics untuk build itu. Uji di emulator Pixel 7 menunjukkan alur utama berjalan. Saya masih perlu hasil uji dari HP fisik dan bukti bahwa telemetri sudah masuk ke Firebase.

2. Bagaimana Anda memutuskan untuk menahan atau melanjutkan rilis?

Saya menahan rilis jika tester gagal masuk, aplikasi sering tertutup sendiri, atau bukti uji masih kurang. Saya bisa melanjutkan rilis secara bertahap setelah alur utama berhasil di perangkat uji dan laporan Firebase sudah diperiksa. Untuk Campus Notify, saya masih menahan perluasan rilis karena uji baru dilakukan di satu emulator dan hasil di Firebase Console belum terverifikasi.

3. Data apa yang tidak perlu dikirim ke layanan monitoring?

Saya tidak perlu mengirim email, kata sandi, token, ID pengguna, URL privat, atau isi formulir. Untuk mengetahui apakah fitur pengumuman dipakai, saya cukup mencatat event announcement_opened dengan screen_name bernilai home.
