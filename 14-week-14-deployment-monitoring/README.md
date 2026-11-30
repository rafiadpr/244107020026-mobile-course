# Tugas 1 : Menyiapkan kandidat rilis beta

1. [Campus Notify](campus_notify/) disalin dari proyek CI pertemuan 13.
2. Versi di [`pubspec.yaml`](campus_notify/pubspec.yaml) naik dari `1.0.0+1` ke `1.0.1+2`. Angka patch naik ke `1` dan nomor build naik ke `2` untuk kandidat beta.

| Pemeriksaan | Hasil |
| --- | --- |
| `flutter pub get` | Dependensi terpasang |
| `dart format --output=none --set-exit-if-changed .` | Lulus, 40 berkas diperiksa tanpa perubahan |
| `flutter build appbundle --release` | Berhasil membuat `app-release.aab` (51,1 MiB) |
| Analisis dan tes Flutter | Bukti tangkapan layar disimpan di folder [`screenshots/`](screenshots/) setelah rangkaian tugas selesai |

AAB disimpan di `campus_notify/build/app/outputs/bundle/release/app-release.aab`. Manifest Android mencatat `versionName` `1.0.1` dan `versionCode` `2`. Folder `build/` diabaikan oleh Git.
