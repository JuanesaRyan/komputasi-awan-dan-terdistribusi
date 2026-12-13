# Jurnal Proses — Tugas 12

## Platform PaaS dipilih
- Nama platform & alasan: **PythonAnywhere** (paket *Beginner / Free Tier*). Dipilih karena mendukung aplikasi web Python/Flask berbasis WSGI secara native, menyediakan sertifikat HTTPS otomatis pada subdomain `.pythonanywhere.com`, tetap aktif tanpa mekanisme auto-sleep setiap beberapa menit selama periode penilaian, serta tidak meminta verifikasi kartu kredit sama sekali.

## Kendala saat deploy
- Error build/start yang ditemui dan cara mengatasinya:
    - *Verifikasi kartu kredit pada platform awal (Render):** Pada percobaan awal, kelompok kami mengonfigurasi deployment di Render dengan memilih paket Free ($0/month), namun platform tetap memunculkan dialog Add Card yang mewajibkan verifikasi kartu kredit saat tombol Deploy web service ditekan. Sesuai ketentuan tugas yang tidak mewajibkan kartu kredit, kami beralih menggunakan PythonAnywhere yang sepenuhnya gratis tanpa kartu kredit.
    - Versi aplikasi yang tampil masih kode skeleton (`TODO`):** Setelah konfigurasi awal selesai, halaman utama sempat menampilkan teks bawaan `TODO: tampilkan info kelompok` karena perubahan pada branch kerja `wayan` belum digabungkan (merge) ke branch `main` sebelum di-clone di server. Masalah teratasi setelah melakukan merge ke `main`, menjalankan `git pull origin main` pada Bash console PythonAnywhere, dan menekan tombol Reload pada tab Web.
    - *Penyesuaian path sub-direktori pada WSGI:** Karena file `app.py` tidak berada di root repositori melainkan di dalam `tugas-12-implementasi-paas/app`, file konfigurasi WSGI bawaan perlu dimodifikasi secara manual dengan menambahkan jalur sub-direktori tersebut ke `sys.path` agar modul `app` dapat ditemukan saat proses startup.

## Link aplikasi aktif
- https://juanesastev.pythonanywhere.com

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| 13-12-2026 | GPT | cara deploy di pythonanywhere.com | membuat akun di PythonAnywhere, menyiapkan project Python (Flask atau Django), kemudian mengunggah source code melalui GitHub atau secara manual. Selanjutnya, buat virtual environment, install seluruh library yang dibutuhkan melalui requirements.txt, lalu masuk ke menu Web untuk membuat aplikasi baru dan mengatur konfigurasi Python serta file WSGI agar server dapat menjalankan project. Setelah konfigurasi selesai, klik Reload untuk mengaktifkan website. Jika berhasil, website sudah dapat diakses secara online melalui alamat username.pythonanywhere.com. Untuk memperbarui website, cukup lakukan git pull jika menggunakan GitHub, kemudian klik Reload kembali. | - |
| ... | ... | ... | ... | ... |
