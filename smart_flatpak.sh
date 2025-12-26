#!/bin/bash

# Warna tampilan
HIJAU='\033[0;32m'
MERAH='\033[0;31m'
KUNING='\033[1;33m'
BIRU='\033[0;34m'
NC='\033[0m'

# Fungsi Deteksi DE
deteksi_de() {
    if [ "$XDG_CURRENT_DESKTOP" = "" ]; then
        DESKTOP=$XDG_SESSION_DESKTOP
    else
        DESKTOP=$XDG_CURRENT_DESKTOP
    fi
    
    # Konversi ke huruf kecil untuk pengecekan
    DESKTOP_LOWER=$(echo "$DESKTOP" | tr '[:upper:]' '[:lower:]')
}

header() {
    clear
    deteksi_de
    echo -e "${BIRU}===================================================${NC}"
    echo -e "${BIRU}      SMART FLATPAK MANAGER (AUTODETECT DE)       ${NC}"
    echo -e "${BIRU}===================================================${NC}"
    echo -e "Sistem Terdeteksi: ${KUNING}${DESKTOP:-Unknown}${NC}"
    
    # Memberikan rekomendasi berdasarkan DE
    if [[ "$DESKTOP_LOWER" == *"gnome"* ]]; then
        REKOMENDASI="Opsi 1 (GNOME Plugin)"
    elif [[ "$DESKTOP_LOWER" == *"kde"* ]] || [[ "$DESKTOP_LOWER" == *"plasma"* ]]; then
        REKOMENDASI="Opsi 2 (KDE/Discover Plugin)"
    else
        REKOMENDASI="Opsi 3 (Standar/XFCE)"
    fi
    echo -e "Rekomendasi     : ${HIJAU}${REKOMENDASI}${NC}"
    echo -e "---------------------------------------------------"
}

cek_status() {
    if command -v flatpak &> /dev/null; then
        echo -e "Status Flatpak  : ${HIJAU}[TERINSTAL]${NC}"
    else
        echo -e "Status Flatpak  : ${MERAH}[BELUM TERINSTAL]${NC}"
    fi
}

while true; do
    header
    cek_status
    echo -e "\n${BIRU}[ MENU INSTALASI ]${NC}"
    echo "1. Install untuk GNOME (Software Center)"
    echo "2. Install untuk KDE Plasma (Discover)"
    echo "3. Install Standar (XFCE/CLI Only)"
    
    echo -e "\n${HIJAU}[ MAINTENANCE ]${NC}"
    echo "4. Update & Bersihkan Sampah"
    echo "5. Cari Aplikasi (Search)"
    
    echo -e "\n${KUNING}[ REPAIR & FIX ]${NC}"
    echo "6. Jalankan Auto-Fix (Seccomp & UserNS)"
    
    echo -e "\n${MERAH}[ UNINSTALL ]${NC}"
    echo "7. Hapus Total Flatpak"
    
    echo -e "\n${NC}q. Keluar"
    echo -e "---------------------------------------------------"
    read -p "Masukkan pilihan Anda: " opt

    case $opt in
        1)
            sudo apt update && sudo apt install -y flatpak gnome-software-plugin-flatpak
            sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
            echo -e "${HIJAU}Selesai! Silakan restart untuk sinkronisasi GNOME Software.${NC}"
            read -p "Enter..." ;;
        2)
            sudo apt update && sudo apt install -y flatpak plasma-discover-backend-flatpak
            sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
            echo -e "${HIJAU}Selesai! Silakan restart untuk sinkronisasi KDE Discover.${NC}"
            read -p "Enter..." ;;
        3)
            sudo apt update && sudo apt install -y flatpak
            sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
            read -p "Selesai. Enter..." ;;
        4)
            echo "Memperbarui aplikasi..."
            flatpak update -y
            echo "Membersihkan file sisa..."
            flatpak uninstall --unused -y
            read -p "Maintenance Selesai. Enter..." ;;
        5)
            read -p "Masukkan nama aplikasi yang dicari: " cari
            flatpak search "$cari"
            read -p "Tekan Enter untuk kembali ke menu..." ;;
        6)
            echo "Menjalankan perbaikan sistem..."
            # Fix User Namespaces
            echo 'kernel.unprivileged_userns_clone=1' | sudo tee /etc/sysctl.d/99-flatpak.conf && sudo sysctl -p /etc/sysctl.d/99-flatpak.conf
            # Fix libseccomp
            sudo apt install -y libseccomp2
            # Repair database
            sudo flatpak repair
            echo -e "${HIJAU}Perbaikan selesai!${NC}"
            read -p "Enter..." ;;
        7)
            echo -e "${MERAH}Menghapus semua aplikasi dan sistem Flatpak...${NC}"
            flatpak uninstall --all -y
            sudo apt purge -y flatpak gnome-software-plugin-flatpak plasma-discover-backend-flatpak
            sudo apt autoremove -y
            read -p "Selesai. Enter..." ;;
        q) exit 0 ;;
        *) echo "Pilihan tidak valid."; sleep 1 ;;
    esac
done
