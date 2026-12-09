# Security review Campus Notify

## Demo penyimpanan pada build debug

Pada emulator Android 13, nilai contoh terbaca sebagai teks biasa di `SharedPreferences`. Di `FlutterSecureStorage`, kedua entri token sesi tersimpan tanpa menampilkan nilainya sebagai teks biasa. Setelah keluar dari aplikasi, kedua entri token sesi terhapus.
