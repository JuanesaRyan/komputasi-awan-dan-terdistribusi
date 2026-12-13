# Tugas 12 (Pekan 12) — Implementasi PaaS

**Materi terkait:** Platform as a Service (PaaS).

## Studi Kasus

Pengembang FoodGo ingin fokus menulis **kode aplikasi Python** tanpa mau mengurus sistem operasi server, *patching* keamanan, atau konfigurasi web server — inilah nilai jual utama PaaS dibanding IaaS (Tugas 11).

## Catatan Biaya (Baca Sebelum Mulai)

Berbeda dari tugas lain di repo ini, tugas ini **memang perlu mendaftar akun** di penyedia PaaS — tapi tetap **gratis, tanpa tagihan**, selama kalian pakai tingkatan *free tier* dan tidak memasukkan data kartu pembayaran ke fitur berbayar. Rekomendasi platform yang **tidak meminta kartu kredit sama sekali** untuk tier gratis:

- **[Render](https://render.com/)** — free tier "Web Service", cukup daftar pakai akun GitHub, tidak perlu kartu kredit.
- **[PythonAnywhere](https://www.pythonanywhere.com/)** — free tier "Beginner", tidak perlu kartu kredit.

Jika kelompok kalian ingin coba platform lain (Railway, Fly.io, dll.) yang mungkin meminta verifikasi kartu, itu **pilihan opsional dan risiko kalian sendiri** — pastikan paham batas *free tier*-nya dan set budget alert, jangan sampai tertagih. Dosen **tidak mewajibkan** platform yang meminta kartu kredit.

## Tugas Kelompok

1. Gunakan skeleton aplikasi web sederhana di `app/app.py` (Flask) — lengkapi TODO agar aplikasi menampilkan info dasar (mis. nama kelompok, waktu server, dan endpoint `/health`).
2. **Uji lokal dulu** sebelum deploy:
   ```bash
   cd app
   python3 -m venv venv && source venv/bin/activate
   pip install -r requirements.txt
   python3 app.py
   # buka http://localhost:5000
   ```
3. Deploy ke platform PaaS pilihan kalian (ikuti tutorial resmi platform tsb — umumnya: hubungkan repo GitHub kalian, platform otomatis build & jalankan tanpa kalian mengatur OS/web server).
4. Catat **link aplikasi yang aktif** (URL publik) di `README.md`.
5. Tulis analisis: apa saja yang **tidak perlu kalian urus sendiri** dibanding jika ini dideploy manual sebagai IaaS di Tugas 11 (mis. OS patching, instalasi web server, konfigurasi port, TLS/HTTPS otomatis).

## Analisis yang Wajib Ditulis di `README.md`

1. Link aplikasi yang aktif + screenshot aplikasi diakses dari browser.
2. Tabel perbandingan **tanggung jawab kalian vs tanggung jawab platform** (kaitkan ke *Shared Responsibility* yang akan dibahas lebih dalam di Tugas 14).
3. Apa yang terjadi jika aplikasi kalian butuh **library sistem operasi khusus** yang tidak didukung platform PaaS (mis. driver khusus) — jelaskan kapan justru IaaS/kontainer custom (Tugas 11) lebih tepat dibanding PaaS.

# Tugas 12 (Pekan 12): Implementasi PaaS

Aplikasi Flask sederhana FoodGo yang di-deploy ke **PythonAnywhere** (paket *Beginner*, gratis).

**Kelompok:** I Wayan Juanesa Ryan Pradita & Steven Indramer

## 1. Link Aplikasi Aktif

| Endpoint | URL | Isi |
|---|---|---|
| Halaman utama | https://juanesastev.pythonanywhere.com | Nama anggota dan waktu server (WIB) |
| Health check | https://juanesastev.pythonanywhere.com/health | JSON berisi `status`, `kelompok`, `timestamp` |

![Halaman utama di browser](bukti/09-tampilan-browser.png)

![Endpoint /health di browser](bukti/10-tampilan-browser-health.png)

## Menjalankan Secara Lokal

```bash
cd app
python3 -m venv venv && source venv/bin/activate   # Windows: py -m venv venv lalu .\venv\Scripts\activate
pip install -r requirements.txt
python3 app.py                                     # buka http://localhost:5000
```

| Halaman utama | `/health` |
|---|---|
| ![Uji lokal](bukti/01-uji-lokal.png) | ![Uji lokal health](bukti/02-uji-lokal-health.png) |

![Terminal saat uji lokal](bukti/03-tampilan-terminal-saat-uji-lokal.png)

## Langkah Deploy ke PythonAnywhere

1. Daftar akun *Beginner* dan konfirmasi email.

   ![Daftar akun](bukti/04-daftar-akun.png)

2. Clone repositori lewat Bash console:

   ```bash
   git clone https://github.com/JuanesaRyan/komputasi-awan-dan-terdistribusi.git
   ```

   ![Clone repo](bukti/05-clone-repo.png)

3. Buka tab **Web**, lalu **Add a new web app**.

   ![Menu Web](bukti/06-buka-menu-web.png)

4. Sesuaikan file WSGI agar menunjuk ke sub-direktori `app`:

   ```python
   import sys

   path = '/home/juanesastev/komputasi-awan-dan-terdistribusi/tugas-12-implementasi-paas/app'
   if path not in sys.path:
       sys.path.append(path)

   from app import app as application
   ```

   ![Konfigurasi WSGI](bukti/07-wsgi-config.png)

5. Tekan **Reload**. Untuk pembaruan berikutnya: `git pull origin main`, lalu Reload lagi.

   ![Reload web app](bukti/08-web-reload.png)

> **Masa aktif:** situs gratis ini dijadwalkan nonaktif pada **13 Januari 2027**. Perpanjang dengan tombol *Run until 1 month from today* di tab Web jika penilaian belum selesai.

## 2. Tanggung Jawab Kami vs Platform (PaaS vs IaaS)

Pembanding IaaS adalah VM cloud (mis. EC2), yang di Tugas 11 kami simulasikan dengan container Docker `ubuntu:22.04`.

| Aspek | IaaS (Tugas 11) | PaaS (Tugas 12, PythonAnywhere) |
|---|---|---|
| Hardware dan jaringan fisik | Penyedia | Penyedia |
| Sistem operasi dan *patching* | Kami: memilih Ubuntu 22.04 dan merawatnya | Platform |
| Paket sistem | Kami: `apt-get install cron procps` di `Dockerfile` | Platform: memakai yang sudah disediakan, tanpa akses root |
| Runtime Python | Kami: memasang dan memperbarui sendiri | Platform menyediakan, kami memilih versinya |
| Dependensi Python | Kami | Kami tetap bertanggung jawab atas kecocokan versi, walau Flask sudah tersedia di platform |
| Web server / WSGI | Kami: memasang dan mengatur (mis. Nginx + Gunicorn) | Platform menjalankan server, kami hanya mengedit file WSGI |
| Proses saat startup | Kami: `ENTRYPOINT` menjalankan `provision.sh` | Platform, cukup tekan **Reload** |
| Port dan firewall | Kami: membuka port dan mengatur *security group* | Platform: tidak ada port yang kami atur |
| TLS/HTTPS dan domain | Kami: menyiapkan domain dan sertifikat | Platform: HTTPS pada subdomain `.pythonanywhere.com` |
| Kode aplikasi dan datanya | Kami | Kami |
| Deploy pembaruan | Kami: build ulang dan jalankan ulang | Kami: `git pull` lalu Reload |
| Ketersediaan | Kami: memantau dan menyalakan ulang | Platform menjaga server, kami tetap harus memperpanjang masa aktif situs |

**Kesimpulan:** di PythonAnywhere, pekerjaan kami tinggal kode, konfigurasi WSGI, dan pembaruan aplikasi. Tidak ada OS, web server, port, atau sertifikat yang perlu kami urus. Imbalannya, kendali berkurang: kami mengikuti versi, batas sumber daya, dan aturan jaringan milik platform. Pada paket gratis, misalnya, akses internet keluar dibatasi ke daftar situs yang diizinkan dan kuota CPU untuk console hanya 100 detik per hari.

Blok `app.run(...)` dan variabel `PORT` di `app.py` hanya terpakai saat uji lokal. Di PythonAnywhere, objek `app` diimpor langsung lewat file WSGI.

## 3. Jika Butuh Library Sistem Operasi Khusus

Di PythonAnywhere kami tidak memiliki akses root, sehingga tidak bisa menjalankan `apt-get install`. Paket Python masih bisa dipasang dengan `pip`, tetapi jika paket itu bergantung pada library sistem yang belum tersedia, instalasi atau `import` akan gagal. Pilihannya hanya meminta platform menambahkan library tersebut, mencari pengganti, atau pindah.

IaaS atau kontainer custom lebih tepat jika aplikasi:

- **Butuh paket sistem tertentu.** Contoh: FoodGo ingin membuat struk PDF atau mengolah video menu dengan program yang tidak tersedia di platform. Di `Dockerfile` cukup ditambahkan pada baris `apt-get install`, seperti saat kami memasang `cron`.
- **Butuh proses latar atau layanan tambahan**, misalnya `cron` tiap menit seperti di Tugas 11. Paket gratis PythonAnywhere tidak menyediakan *always-on task*.
- **Butuh driver atau modul kernel.** Contoh: driver printer dapur atau GPU. Kontainer saja tidak cukup karena berbagi kernel dengan host, sehingga driver harus dipasang di host. Untuk itu diperlukan VM (IaaS) atau mesin fisik yang dikelola sendiri.

Sebaliknya, untuk aplikasi web Flask sederhana seperti ini, PaaS lebih tepat karena jauh lebih sedikit yang harus dirawat.

## Struktur Submission

```
tugas-12-implementasi-paas/
├── README.md      # Link aplikasi aktif + analisis
├── JURNAL.md       # Kendala saat deploy (error build, dsb)
├── app/
│   ├── app.py
│   └── requirements.txt
└── bukti/          # Screenshot aplikasi live + dashboard platform PaaS
```

## Rubrik Penilaian (Tugas 12)

| Komponen | Bobot | Kriteria |
|---|---|---|
| Aplikasi berhasil di-deploy & aktif | 40% | Link diakses dosen/asisten dan benar-benar berfungsi saat penilaian |
| Analisis tanggung jawab PaaS vs IaaS | 30% | Perbandingan konkret, bukan definisi umum |
| Bukti proses deploy | 15% | Screenshot dashboard platform, log build |
| Proses & kontribusi kelompok | 15% | `JURNAL.md`, commit history |

## Batasan Penggunaan AI (Level 2)

Kebijakan **Level 2 (AI Assisted Idea Generation & Structuring)** berlaku — lihat [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Boleh bertanya ke AI langkah umum deploy ke platform PaaS untuk orientasi awal; **tidak boleh** meminta AI menuliskan isi `# TODO` di `app/app.py` atau menuliskan analisis akhir tanggung jawab PaaS vs IaaS. Catat pemakaian AI di "Log Penggunaan AI" pada `JURNAL.md`.

- Karena hasil akhirnya adalah link publik yang bisa dicek langsung, dosen/asisten akan mengakses aplikasi kalian **secara langsung saat penilaian** — pastikan tetap aktif (tidak di-sleep karena tidak dipakai lama, atau kalian tahu cara membangunkannya) sampai jadwal penilaian selesai.
- `JURNAL.md` wajib mencatat langkah konfigurasi apa saja yang dilakukan di dashboard platform (bukan cuma "klik deploy") beserta screenshot tiap langkah penting di `bukti/`.
