# 🚀 Smart Flatpak Manager (Debian/Kali Edition)

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-Debian%20%7C%20Kali%20Linux-lightgrey.svg)
![Bash](https://img.shields.io/badge/language-Bash-4EAA25.svg)

**Smart Flatpak Manager** adalah alat berbasis CLI (Command Line Interface) yang dirancang untuk menyederhanakan instalasi, manajemen, dan perbaikan Flatpak pada sistem operasi berbasis Debian, khususnya Kali Linux. Script ini dilengkapi dengan fitur **Autodetect Desktop Environment** untuk memberikan rekomendasi instalasi yang paling sesuai dengan sistem Anda.



## ✨ Fitur Utama

* 🔍 **Smart Autodetect**: Mendeteksi secara otomatis apakah Anda menggunakan GNOME, KDE Plasma, atau XFCE.
* 🛠️ **One-Click Repair**: Memperbaiki error umum seperti `libseccomp` dan masalah `user namespace` di Kali Linux.
* 📦 **App Management**: Mencari, menginstal, dan memperbarui aplikasi Flatpak dengan mudah.
* 🧹 **System Maintenance**: Membersihkan file *runtime* sampah yang tidak terpakai untuk menghemat ruang disk.
* 🗑️ **Full Uninstaller**: Menghapus Flatpak dan seluruh dependensinya secara bersih dari sistem.

## 🚀 Cara Penggunaan

Cukup salin dan tempel perintah berikut di terminal Anda untuk menjalankan script secara langsung:

```bash
git clone [https://github.com/USERNAME_ANDA/smart-flatpak-manager.git](https://github.com/USERNAME_ANDA/smart-flatpak-manager.git)
cd smart-flatpak-manager
chmod +x smart_flatpak.sh
sudo ./smart_flatpak.sh
