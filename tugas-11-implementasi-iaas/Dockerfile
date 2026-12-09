# Simulasi "VM Linux kustom" - base image OS penuh (bukan slim/alpine)
# supaya mendekati pengalaman provisioning VM.
FROM ubuntu:22.04

# Tool untuk skenario backup terjadwal:
#   cron   -> penjadwal tugas (daemon)
#   procps -> perintah ps, buat bukti bahwa cron benar-benar jalan
RUN apt-get update && apt-get install -y cron procps && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/provision

COPY provision.sh .
RUN chmod +x provision.sh

# Mirip user-data script di EC2: jalan otomatis saat "VM" pertama menyala.
ENTRYPOINT ["./provision.sh"]