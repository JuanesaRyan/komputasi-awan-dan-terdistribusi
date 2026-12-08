# Tugas 11 (Pekan 11) — Implementasi IaaS

**Materi terkait:** Infrastructure as a Service (IaaS).

## Studi Kasus

Sebuah perusahaan butuh **server Linux kustom** untuk menjalankan script otomasi internal (mis. backup rutin, pembersihan log, health check) dengan **biaya minimal**.

## Kenapa Docker, Bukan AWS/Azure Free Tier?

Materi IaaS biasanya diajarkan dengan provisioning VM sungguhan di AWS EC2/Azure Free Tier. Di kelas ini, kita **sengaja mengganti dengan Docker container** sebagai simulasi VM, supaya:
- Tidak ada risiko tidak sengaja kena biaya (VM cloud tetap bisa menagih walau "free tier" jika lupa dimatikan, kena data transfer, dsb).
- Tidak perlu kartu kredit/verifikasi identitas untuk daftar akun cloud.
- Semua bisa dikerjakan offline di laptop, kapan saja, tanpa kuota internet besar.

**Konsekuensi yang harus kalian sadari dan analisis** (bagian penting dari penilaian tugas ini): container Docker **bukan virtualisasi penuh** seperti VM sungguhan — container berbagi kernel dengan host, sedangkan VM (baik on-premise via VirtualBox maupun di cloud) punya kernel sendiri yang terisolasi penuh lewat hypervisor. Ini akan kalian bahas di bagian analisis.

## Tugas Kelompok

1. Buat `Dockerfile` yang mensimulasikan "VM Linux kustom" — mulai dari base image OS penuh (bukan `-slim`/`-alpine`), lalu install tools yang dibutuhkan skrip otomasi kalian (mis. `cron`, `rsync`, `curl`).
2. Tulis `provision.sh` — script Bash otomasi **perusahaan** yang benar-benar berguna, pilih salah satu skenario (atau buat versi kalian sendiri, jelaskan di README):
   - **Backup otomatis**: mem-backup sebuah folder ke folder lain terjadwal (pakai `cron`).
   - **Log rotation & cleanup**: menghapus/mengompres log lebih dari N hari.
   - **Health check**: mengecek periodik apakah sebuah service (mis. port tertentu) masih hidup, dan mencatat ke file log jika mati.
3. `Dockerfile` harus meng-copy `provision.sh` ke dalam image dan menjalankannya sebagai bagian dari startup container (simulasi: begitu "VM" menyala, otomasi langsung aktif — seperti *user data script* di EC2).
4. Buktikan otomasi benar-benar berjalan di dalam container (mis. tunjukkan file backup baru muncul, atau log rotation terjadi, atau health check mendeteksi service mati) — screenshot/log di `bukti/`.

## Cara Menjalankan

```bash
docker build -t foodgo-custom-vm .
docker run --rm -it foodgo-custom-vm
```

## Analisis yang Wajib Ditulis di `README.md`

1. Jelaskan mengapa skenario ini termasuk **IaaS** (bukan PaaS/SaaS) — kaitkan dengan siapa yang bertanggung jawab mengelola apa (OS, runtime, aplikasi) di model IaaS.
2. Jelaskan **perbedaan Docker container vs VM sungguhan** (isolasi kernel, overhead, use case mana yang lebih cocok untuk container vs VM) — dan kapan simulasi Docker ini **tidak cukup** merepresentasikan IaaS asli (mis. jika perusahaan butuh kernel Linux custom atau OS berbeda dari host).
3. Estimasi kasar: jika ini benar-benar di-deploy ke VM cloud (mis. AWS EC2 t2.micro Free Tier), instance seperti apa yang dibutuhkan dan berapa biayanya jika keluar dari batas free tier?

## Analisis
 
### 1. Mengapa ini termasuk IaaS (bukan PaaS/SaaS)?
 
Pada IaaS, penyedia cloud hanya menyediakan **infrastruktur**: server virtual, penyimpanan, dan jaringan. Semua yang ada di atasnya jadi tanggung jawab penyewa. Di skenario ini perusahaan sendirilah yang:
 
- memilih dan mengatur **sistem operasi** (Ubuntu 22.04) dan memasang paket (`cron`, `procps`),
- mengelola **runtime/konfigurasi** (jadwal cron, struktur folder, kebijakan retensi),
- menulis dan memelihara **aplikasi/script** (`provision.sh`, `backup.sh`),
- mengurus patching OS, keamanan, dan monitoring.
 
Sedangkan penyedia hanya bertanggung jawab atas hardware, data center, dan hypervisor. Kalau ini PaaS, perusahaan cukup menyerahkan kode dan platform yang mengurus OS serta runtime-nya. Kalau SaaS, perusahaan tinggal memakai layanan backup jadi (mis. Google Drive/Backblaze) tanpa mengelola apa pun di bawahnya. Karena di sini kita bebas memilih OS dan mengatur sendiri dari nol, ini jelas IaaS.
 
### 2. Docker container vs VM sungguhan
 
| Aspek | Docker container | VM (VirtualBox / EC2) |
|---|---|---|
| Kernel | Berbagi kernel dengan host | Kernel sendiri per VM |
| Isolasi | Level proses (namespace, cgroup), lebih tipis | Penuh lewat hypervisor, lebih kuat |
| Overhead | Kecil: start dalam detik, RAM hemat | Besar: harus boot OS lengkap, butuh RAM/disk lebih banyak |
| Ukuran | Puluhan–ratusan MB | Beberapa GB |
| OS | Harus kompatibel dengan kernel host | Bisa OS apa saja (Windows, BSD, Linux lain) |
 
Container cocok untuk aplikasi yang ringan, sering di-deploy ulang, dan banyak instance (microservice, CI/CD). VM cocok untuk beban yang butuh isolasi kuat, OS berbeda, atau kontrol penuh atas sistem.
 
**Kapan simulasi Docker ini tidak cukup mewakili IaaS asli:**
- Jika perusahaan butuh **kernel Linux kustom** atau modul kernel tertentu — container memakai kernel host, jadi tidak bisa diganti.
- Jika butuh **OS berbeda dari host** (mis. Windows Server) — container Linux tidak bisa jalan di atas kernel yang lain.
- Jika butuh isolasi keamanan kuat antar-tenant — celah kernel host bisa berdampak ke semua container.
- Dalam simulasi ini juga tidak ada **init system penuh** (systemd), disk persisten, IP publik, security group, dan snapshot seperti di EC2. Data di `/data` hilang saat container dihapus (kecuali pakai volume), padahal VM asli punya disk (EBS) yang bertahan.
 
### 3. Estimasi kasar jika di-deploy ke VM cloud
 
Beban kerja ini sangat ringan (cron + tar), jadi cukup instance kecil: **1 vCPU, 1 GB RAM** (mis. `t2.micro` / `t3.micro`) dengan disk **8–20 GB** (EBS gp3).
 
Estimasi kasar di luar free tier (region Singapura, harga on-demand, bisa berubah — **cek ulang di AWS Pricing Calculator** sebelum dipakai):
 
| Komponen | Perkiraan per bulan |
|---|---|
| EC2 t3.micro (±730 jam, ±US$0,013/jam) | ±US$9–10 |
| EBS gp3 20 GB (±US$0,09/GB) | ±US$2 |
| Public IPv4 (±US$0,005/jam) | ±US$3,6 |
| Data transfer keluar (di atas batas gratis) | mendekati US$0 untuk beban ini |
| **Total** | **±US$15 per bulan** (±Rp240 ribu, kurs ±Rp16.000) |

## Struktur Submission

```
tugas-11-implementasi-iaas/
├── README.md      # Analisis IaaS + perbedaan Docker vs VM
├── JURNAL.md
├── Dockerfile
├── provision.sh
└── bukti/          # Bukti otomasi berjalan (log, screenshot)
```

## Rubrik Penilaian (Tugas 11)

| Komponen | Bobot | Kriteria |
|---|---|---|
| `Dockerfile` valid & ter-build | 20% | Image berhasil dibangun dari base OS penuh |
| Script otomasi benar-benar berfungsi | 35% | Bukti nyata (log/screenshot) otomasi berjalan sesuai skenario dipilih |
| Analisis IaaS & keterbatasan simulasi Docker | 30% | Paham perbedaan container vs VM, bukan sekadar definisi |
| Proses & kontribusi kelompok | 15% | `JURNAL.md`, commit history |

## Batasan Penggunaan AI (Level 2)

Kebijakan **Level 2 (AI Assisted Idea Generation & Structuring)** berlaku — lihat [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Boleh bertanya opsi skenario otomasi apa saja yang umum dipakai; **tidak boleh** meminta AI menuliskan isi `provision.sh` atau `Dockerfile` secara lengkap. Catat pemakaian AI di "Log Penggunaan AI" pada `JURNAL.md`.

- `JURNAL.md` wajib menjelaskan fungsi tiap bagian `provision.sh` yang kalian tulis, termasuk apa yang terjadi jika salah satu baris dihapus (coba sendiri dan catat hasilnya).
