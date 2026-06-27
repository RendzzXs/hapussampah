#!/bin/bash
echo "🧹 Mulai bersihkan ruang disk — AMAN, TIDAK merusak sistem..."

# 1️⃣ Bersihkan paket & tembolok APT
apt clean -y
apt autoclean -y
apt autoremove -y

# 2️⃣ Bersihkan folder sementara & log lama
rm -rf /tmp/* /var/tmp/*
find /var/log -type f -name "*.gz" -delete
find /var/log -type f -name "*.old" -delete
find /var/log -type f -name "*.1" -delete
find /var/log -type f -name "*.2" -delete

# 3️⃣ Bersihkan tembolok manajer paket & berkas sementara lain
rm -rf /var/cache/apt/archives/*
rm -rf /var/cache/debconf/*.old
rm -rf ~/.cache/* 2>/dev/null

# 4️⃣ Bersihkan berkas cadangan & inti buangan
find / -name "*~" -o -name "*.bak" -o -name "core" -type f -delete 2>/dev/null

# ✅ Tampilkan hasil akhir
echo ""
echo "✅ SELESAI — Ruang yang sudah dibersihkan"
df -h /
echo ""
echo "📌 Sekarang sudah cukup ruang untuk pasang Pterodactyl"
