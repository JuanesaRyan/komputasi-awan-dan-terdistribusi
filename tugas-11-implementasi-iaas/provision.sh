#!/bin/bash
# Tugas 11 - Skenario: Backup otomatis terjadwal (cron)
#
# Alur: siapkan folder -> tulis script backup -> pasang jadwal cron
#       -> nyalakan cron -> backup pertama langsung jalan.

set -euo pipefail

LOG_FILE="/opt/provision/provision.log"
SOURCE_DIR="/data/penting"
BACKUP_DIR="/data/backup"
KEEP=5   # simpan 5 backup terbaru saja, sisanya dihapus

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

log "Provisioning dimulai - simulasi VM baru menyala"

# 1. Siapkan folder dan data contoh
mkdir -p "$SOURCE_DIR" "$BACKUP_DIR"
if [ -z "$(ls -A "$SOURCE_DIR")" ]; then
    echo "id,pesanan,total" > "$SOURCE_DIR/transaksi.csv"
    echo "1,Nasi Goreng,25000" >> "$SOURCE_DIR/transaksi.csv"
    log "Data contoh dibuat di $SOURCE_DIR"
fi

# 2. Tulis script backup (dipanggil oleh cron)
cat > /opt/provision/backup.sh << BACKUP
#!/bin/bash
set -euo pipefail
STAMP=\$(date +%Y%m%d-%H%M%S)
tar -czf "$BACKUP_DIR/backup-\$STAMP.tar.gz" -C "$SOURCE_DIR" .
echo "\$(date '+%Y-%m-%d %H:%M:%S') - Backup dibuat: backup-\$STAMP.tar.gz" >> "$LOG_FILE"
# Hapus backup lama, sisakan $KEEP terbaru
ls -1t "$BACKUP_DIR"/backup-*.tar.gz | tail -n +$((KEEP + 1)) | xargs -r rm -f
BACKUP
chmod +x /opt/provision/backup.sh

# 3. Pasang jadwal cron
#    - tiap menit: tambah 1 transaksi baru (simulasi data berubah)
#    - tiap menit: jalankan backup
#    (di produksi, backup cukup per jam / per hari; per menit hanya biar mudah dibuktikan)
cat > /tmp/crontab.txt << CRON
* * * * * echo "\$(date +\%s),Pesanan baru,15000" >> $SOURCE_DIR/transaksi.csv
* * * * * /opt/provision/backup.sh
CRON
crontab /tmp/crontab.txt
log "Jadwal cron terpasang (backup tiap 1 menit, simpan $KEEP terakhir)"

# 4. Nyalakan cron dan backup pertama
cron
log "Daemon cron aktif"
/opt/provision/backup.sh

log "Provisioning selesai"

# Container tetap hidup + log tampil langsung di terminal
exec tail -f "$LOG_FILE"