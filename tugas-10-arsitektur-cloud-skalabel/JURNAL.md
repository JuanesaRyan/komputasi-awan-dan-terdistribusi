# Jurnal Proses — Tugas 10

## Setup Nginx & multi-instance
- Kendala saat konfigurasi upstream: Konfigurasi upstream (app1–app3, port 8000)
  berjalan tanpa masalah. Kendala yang muncul ada di setup lingkungan: 
  a. Docker Desktop belum berjalan sehingga docker compose gagal terhubung ke Docker engine, diatasi dengan menjalankan Docker Desktop terlebih dahulu  
  b. perintah `python` tidak dikenali, diatasi dengan memakai `py`
  c. log container app kosong karena buffering output Python, sehingga bukti distribusi diambil dari output load_test.py

## Hasil Load Test Horizontal (3 instance)
- Distribusi request per instance: app1 = 100, app2 = 100, app3 = 100 (total 300, ERROR = 0, selesai dalam 0.86 detik). Beban terbagi merata karena Nginx memakai round-robin secara default

## Hasil Setelah Scale-up (4 instance)
- Distribusi request per instance: app1 = 75, app2 = 75, app3 = 75, app4 = 75 (ERROR = 0, selesai dalam 0.75 detik)

## Hasil Vertical Scaling (1 instance besar)
- Latensi/kegagalan dibanding horizontal: ...

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| ... | ... | ... | ... | ... |
