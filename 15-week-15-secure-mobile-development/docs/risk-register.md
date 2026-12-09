# Risk register Campus Notify

| Risiko sisa | Tingkat | Keputusan dan alasan |
| --- | --- | --- |
| Rute dari notifikasi dapat mengarah ke halaman yang keliru. | Rendah | Diterima untuk praktikum. Aplikasi masih memeriksa sesi sebelum membuka halaman dan mengarahkan data notifikasi kosong ke beranda. |
| CA API dapat kedaluwarsa sebelum aplikasi diperbarui. | Sedang | Diterima sementara untuk server uji lokal. Kedua CA sudah diuji dan prosedur rotasi tercatat di [security review](security-review.md#verifikasi-certificate-pinning). |
| Otorisasi akses objek dan pencabutan sesi di backend belum diverifikasi. | Tinggi | Terbuka. Login simulasi cukup untuk praktikum. Penggunaan backend produksi memerlukan verifikasi otorisasi dan pencabutan sesi. |
