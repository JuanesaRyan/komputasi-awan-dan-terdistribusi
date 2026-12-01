# Jurnal Proses — Tugas 10

## Setup Nginx & multi-instance
- Kendala saat konfigurasi upstream: ...

## Hasil Load Test Horizontal (3 instance)
- Distribusi request per instance: ...

## Hasil Setelah Scale-up (4 instance)
- Distribusi request per instance: ...

## Hasil Vertical Scaling (1 instance besar)
- Konfigurasi: `docker run -d --name vertical -p 8080:8000 -e INSTANCE_ID=vertical -e PORT=8000 --cpus=2 --memory=1g tugas-10-arsitektur-cloud-skalabel-app1`.
- Hasil: 300 request (concurrency 30) ke `vertical` semua sukses, ERROR = 0, selesai 0,72 detik.
- Dibanding horizontal (0,86 dtk untuk 3 instance, 0,75 dtk untuk 4 instance): vertical sedikit lebih cepat. Perlu dicatat bahwa vertical dijalankan tanpa Nginx, jadi tidak ada overhead proxy, dan beban masih terlalu ringan untuk membuat 1 instance jenuh. Selisih 0,03 sampai 0,14 detik ini kecil dan belum cukup untuk menyimpulkan mana yang lebih unggul dari sisi performa.


## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| ... | ... | ... | ... | ... |
