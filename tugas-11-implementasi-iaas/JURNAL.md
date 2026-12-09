# Jurnal Proses — Tugas 11

## Pemilihan skenario otomasi
- Skenario dipilih & alasan: Backup otomatis terjadwal dengan cron. Dari tiga opsi, backup paling gampang dibuktikan (file .tar.gz baru muncul sendiri tiap menit) dan paling masuk akal untuk kasus FoodGo karena data transaksi harus aman. Health check dan log rotation sempat dipertimbangkan, tapi buktinya kurang kelihatan atau butuh service tambahan.

## Kendala saat build/run
- Placeholder __ISI_PACKAGE_YANG_DIBUTUHKAN__ di Dockerfile harus diganti dulu, kalau tidak apt-get install gagal saat build.
- Cron tidak otomatis jalan di container seperti di VM biasa (tidak ada systemd), jadi daemon harus dinyalakan manual lewat perintah cron di provision.sh.
- Tanda % di crontab harus ditulis \%, kalau tidak perintah date +%s terpotong dan baris data tidak bertambah.
- Container ikut mati kalau provision.sh selesai, jadi di akhir script dipakai exec tail -f supaya container tetap hidup sekaligus menampilkan log.
- Data di /data hilang saat container dihapus (--rm). Ini jadi bahan analisis perbedaan dengan VM asli yang punya disk persisten.

## Bukti otomasi berjalan
- Ringkasan hasil (detail lengkap di folder bukti/): Setelah docker run, log menampilkan "Provisioning selesai" dan backup pertama langsung dibuat. Dalam beberapa menit berikutnya, ls /data/backup menunjukkan file backup-<timestamp>.tar.gz baru tiap menit dan jumlahnya tertahan di 5 (retensi bekerja). crontab -l menampilkan dua jadwal terpasang, ps aux menunjukkan proses cron aktif, dan tar -tzf memperlihatkan transaksi.csv di dalam backup yang barisnya makin banyak.

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| ... | ... | ... | ... | ... |
