# Security review Campus Notify

## Demo penyimpanan pada build debug

Pada emulator Android 13, nilai contoh terbaca sebagai teks biasa di `SharedPreferences`. Di `FlutterSecureStorage`, kedua entri token sesi tersimpan tanpa menampilkan nilainya sebagai teks biasa. Setelah keluar dari aplikasi, kedua entri token sesi terhapus.

## Verifikasi certificate pinning

Dio menerima CA utama dan cadangan saat diuji pada server HTTPS lokal. Koneksi ditolak ketika CA berbeda, nama host tidak cocok, atau pin kosong. Login Campus Notify masih memakai simulasi, sehingga otorisasi dan validasi di sisi server belum diuji.

Pengelola Campus Notify memegang tanggung jawab atas pin. CA uji utama berlaku sampai 9 Desember 2027 dan CA cadangan sampai 8 Desember 2028. Untuk rotasi, sertakan CA lama dan CA baru dalam satu rilis aplikasi, pindahkan server ke CA baru setelah rilis terpasang, lalu keluarkan CA lama pada rilis berikutnya.
