# Threat model Campus Notify

| Aset | Ancaman | Kontrol yang Sudah Ada | Risiko Awal |
| --- | --- | --- | --- |
| Token sesi | Token yang bocor dapat dipakai untuk membuka sesi. | Aplikasi menyimpan token di penyimpanan aman dan menghapusnya saat pengguna keluar. | Sedang |
| Token perangkat FCM | Token utuh bisa tersalin ke aplikasi lain lewat clipboard. | Hanya pengguna yang sudah masuk yang bisa membuka halaman debug. | Tinggi |
| Data notifikasi | Isi notifikasi bisa terbaca di log perangkat. | Belum ada pembatasan isi log notifikasi. | Tinggi |
| Permintaan registrasi perangkat | Token bisa terbaca di jaringan jika koneksi memakai HTTP. | Alamat API bawaan memakai HTTPS. | Sedang |
| Navigasi pengumuman | Rute yang salah bisa membuka halaman yang keliru. | Aplikasi membuka beranda jika data notifikasi kosong. | Rendah |
