# Laporan rilis beta Campus Notify

## Kandidat rilis

| Artefak | Commit | Catatan |
| --- | --- | --- |
| app-release.aab | dd57000 | Versi 1.0.1+2, ukuran 51,1 MiB, memakai kunci debug. |
| app-release.apk | dd57000 | APK untuk uji instalasi dan alur utama. |
| app-debug.apk | cafd6d9 | APK versi 1.0.1+2 untuk uji Crashlytics dan Analytics. |

Pemasangan dependensi dan pemeriksaan format Dart berhasil. [README pertemuan 14](../README.md)

- `flutter analyze --fatal-infos` lulus [Screenshot hasil analisis](../screenshots/flutter_analyze.png)
- `flutter test` lulus untuk semua 65 tes. [Screenshot hasil tes](../screenshots/flutter_test.png)

## Bukti instalasi dan hasil uji

APK rilis versi 1.0.1+2 berhasil dipasang lewat ADB di emulator HP Pixel 7 dengan Android 13 (API 33). Uji lokal memakai akun contoh. APK belum dibagikan lewat Google Play atau Firebase App Distribution.

| Langkah uji | Hasil yang diharapkan | Hasil uji |
| --- | --- | --- |
| Buka aplikasi setelah instalasi | Halaman masuk tampil | Halaman masuk tampil |
| Tekan **Masuk** dengan akun contoh | Beranda tampil | Beranda tampil. [Tangkapan layar beranda](../screenshots/tugas_2_beranda.png) |
| Pilih **Buka Pengumuman #42** | Detail pengumuman terbuka | Judul dan isi tampil. [Tangkapan layar pengumuman](../screenshots/tugas_2_pengumuman.png) |
| Kembali ke beranda, lalu keluar | Halaman masuk tampil lagi | Aplikasi kembali ke beranda, lalu ke halaman masuk |

## Temuan dan dampak

| Temuan | Dampak untuk rilis |
| --- | --- |
| kesalahan nonfatal muncul di Logcat. Crashlytics mengantrekan laporan setelah aplikasi dibuka ulang. | Laporan uji belum terlihat di data server yang tersedia. |
| Logcat mencatat announcement_opened dengan screen_name=home. API Firebase menunjukkan bahwa aplikasi Android terhubung ke Google Analytics. | Event belum terverifikasi di DebugView. |

Akses browser menghambat pemeriksaan dashboard Firebase.

## Keputusan dan langkah berikutnya

**Tahan distribusi yang lebih luas.** Alur utama sudah lulus di satu emulator. Keputusan rilis menunggu bukti telemetri di Firebase dan hasil uji di HP fisik.

1. Cocokkan laporan Crashlytics dengan versi dan nomor build. Cari announcement_opened dan nilai screen_name di DebugView.
2. Siapkan build dengan nomor baru. Gunakan kunci unggah jika memakai Google Play Internal testing.
3. Uji instalasi dan alur utama di HP Android fisik lewat pengujian privat. Catat masalah yang muncul sebelum meninjau keputusan rilis.

## Penggunaan AI dan verifikasi saran

| Konteks log yang sudah disaring | Saran AI dan cara verifikasi |
| --- | --- |
| System UI isn't responding (com.android.systemui) | AI menyarankan untuk memeriksa proses yang macet. Saya memakai ADB untuk melihat jendela aktif, menutup dialog System UI, lalu mengulang langkah sampai Pengumuman #42 tampil. |
| Uji Crashlytics Pertemuan 14 dan report successfully enqueued | AI menyarankan untuk membuka ulang aplikasi dan melihat status laporan. Logcat menunjukkan laporan masuk antrean. Pencarian lewat API Crashlytics belum menemukan laporan uji. |
| announcement_opened dengan screen_name=home | AI menyarankan untuk mencocokkan nama event dan parameternya dengan kode. Saya menekan **Buka Pengumuman #42** di Pixel 7 dan melihat nilai yang sama di Logcat. Pemeriksaan event di DebugView masih tertunda. |
