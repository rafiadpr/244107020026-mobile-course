# Laporan rilis beta Campus Notify

## Kandidat rilis

| Artefak | Commit | Catatan |
| --- | --- | --- |
| app-release.aab | dd57000 | Versi 1.0.1+2, ukuran 51,1 MiB, memakai kunci debug. |
| app-release.apk | dd57000 | APK untuk uji instalasi dan alur utama. |
| app-debug.apk | cafd6d9 | APK versi 1.0.1+2 untuk uji Crashlytics dan Analytics. |

Pemasangan dependensi dan pemeriksaan format Dart berhasil. Bukti flutter analyze dan flutter test menyusul di akhir rangkaian tugas. [README pertemuan 14](../README.md)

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
