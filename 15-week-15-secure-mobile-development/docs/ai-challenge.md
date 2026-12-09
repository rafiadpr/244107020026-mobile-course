# AI Challenge

## Prompt dan konteks

> Tinjau potongan alur autentikasi Flutter ini. Untuk tiap temuan, sebutkan kategori OWASP Mobile Top 10 (2024), dampak, dan cara memeriksa kodenya. Tandai asumsi tentang backend atau perilaku paket.
>
> Konteks yang disamarkan. Saat Dio menerima HTTP 401, interceptor membaca token pembaruan dari penyimpanan aman, mencoba memperbarui sesi, lalu mengulang permintaan sekali. Jika pembaruan gagal, interceptor menghapus token sesi.

## Temuan dan keputusan

| Usulan awal | Hasil verifikasi dan keputusan |
| --- | --- |
| Galat penyimpanan pada alur autentikasi (M3) dapat membuat permintaan tidak selesai. | Dikonfirmasi dari alur kode. Pembacaan token pembaruan dan beberapa panggilan penghapusan bisa melempar galat sebelum interceptor memberi hasil ke Dio. Saya prioritaskan temuan ini karena menghambat pemulihan sesi setelah HTTP 401. |
| Token sesi disimpan sebagai teks biasa (M9). | Ditolak. Demo sebelumnya dan kode `TokenStore` menunjukkan bahwa token sesi memakai `FlutterSecureStorage`. |
| Backend mencabut sesi setelah token lokal dihapus (M3). | Belum terverifikasi karena login memakai simulasi. Risiko ini tetap terbuka di laporan sebelumnya. |

## Perbaikan dan bukti

[Klien Dio](../campus_notify/lib/data/api_client.dart) menangani galat baca dan hapus token dengan pesan tetap. Pembaruan sesi tetap dicoba sekali. Jika permintaan ulang gagal, permintaan awal yang menangani pembersihan sesi.

[Tes regresi](../campus_notify/test/auth_layers_test.dart) memakai penyimpanan tiruan yang gagal membaca dan menghapus token. Tes memeriksa bahwa permintaan selesai dengan `DioException` dan hanya satu permintaan mencapai adapter. Eksekusi tes dijadwalkan pada tahap akhir.
