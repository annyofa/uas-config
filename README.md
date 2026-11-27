# Konfigurasi Server UAS Sistem Operasi

Repositori ini berisi file konfigurasi utama dari server Ubuntu Server 26.04 LTS (VirtualBox, jaringan Host-Only) untuk Projek UAS mata kuliah Sistem Operasi. Seluruh kredensial telah disamarkan (`[REDACTED]`).

**Penyusun:** Annisa Mutiara Yofa (A11.2025.16508)
**Domain internal:** `a11202516508.local`
**IP server:** `192.168.65.8`

## Layanan

| Layanan | Perangkat lunak | Keterangan |
|---|---|---|
| DNS | BIND9 | Zona `a11202516508.local` (record ns1, www, admin, ftp, mail, MX) |
| Web server | Nginx + PHP-FPM | 3 virtual host: aplikasi utama, `admin.`, dan `mail.` |
| Database | MariaDB | Database aplikasi `webapp_db` dengan user khusus |
| FTP | vsftpd | Akun terbatas (chroot) ke direktori aplikasi, tanpa shell |
| Mail | Postfix + Dovecot | SMTP dan IMAP/POP3, format Maildir |
| Webmail | Roundcube | `mail.a11202516508.local` |
| Firewall | ufw | Hanya port yang dibutuhkan yang dibuka |
| Anti brute-force | fail2ban | Jail `sshd` |
| Akses jarak jauh | OpenSSH | Hanya autentikasi key, login root dan password dinonaktifkan |
| Backup | cron + mariadb-dump | Backup harian database pukul 02:00 |

## Struktur Direktori

| Folder | Isi |
|---|---|
| `bind/` | File zona DNS |
| `nginx/` | Virtual host aplikasi, panel admin, dan webmail |
| `vsftpd/` | Konfigurasi FTP server |
| `mail/` | Ringkasan konfigurasi Postfix dan Dovecot |
| `ssh/` | Hardening SSH |
| `fail2ban/` | Konfigurasi jail |
| `backup/` | Skrip backup dan jadwal cron |
| `webapp-admin/` | Konfigurasi panel admin (kredensial disamarkan) |
| `ufw-status.txt` | Aturan firewall aktif |

## Catatan Keamanan

- Password database, hash admin, dan password akun lain **tidak disimpan** di repositori ini.
- Alamat IP dan domain hanya berlaku di jaringan Host-Only lab.
