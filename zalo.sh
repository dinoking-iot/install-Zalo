#!/bin/bash

# ==============================================================================
# PROJECT: Zalo Linux Installer & Cleanup Helper (BigLinux / Manjaro / Arch)
# VERSION: 11.0 (Directory-Lock Anti-Duplicate Autostart + Silent System Tray)
# LANGUAGE: Bilingual English - Vietnamese
# ==============================================================================

# --- [1. PREVENT RUNNING SCRIPT AS ROOT] ---
if [ "$EUID" -eq 0 ]; then
    echo -e "\033[1;31m[ERROR / LỖI] Không chạy script này bằng quyền root hoặc sudo!\033[0m"
    echo -e "Vui lòng chạy bằng tài khoản người dùng bình thường: \033[1;32mbash zalo.sh\033[0m"
    exit 1
fi

# --- [2. ENVIRONMENT & LOGGING SETUP] ---
CURRENT_USER=$(whoami)
CURRENT_HOME=$(eval echo "~$CURRENT_USER")
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"
LOG_FILE="$LOG_DIR/helper_execution_$(date '+%Y%m%d').log"

mkdir -p "$LOG_DIR"
exec > >(tee -a "$LOG_FILE") 2>&1

if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS_NAME=$NAME
    OS_ID=$ID
else
    OS_NAME="Unknown Linux"
    OS_ID="unknown"
fi

DISPLAY_SERVER=${XDG_SESSION_TYPE:-"unknown"}
DESKTOP_ENV=${XDG_CURRENT_DESKTOP:-"unknown"}
ERROR_COUNT=0

echo "========================================================================"
echo "LOG TIMESTAMP: $(date '+%Y-%m-%d %H:%M:%S')"
echo "OS: $OS_NAME ($OS_ID) | User: $CURRENT_USER | Session: $DISPLAY_SERVER ($DESKTOP_ENV)"
echo "========================================================================"

# --- [3. NOTIFICATION & PROGRESS ENGINE] ---
show_notification() {
    local title_en="$1" title_vi="$2" msg_en="$3" msg_vi="$4"
    echo -e "\n[EN] $title_en: $msg_en"
    echo -e "[VI] $title_vi: $msg_vi"
    if command -v notify-send &> /dev/null && [ -n "$DBUS_SESSION_BUS_ADDRESS" ]; then
        notify-send -a "AppHelper" -i "system-run" "$title_en / $title_vi" "$msg_en \n $msg_vi"
    fi
}

show_progress() {
    local duration=$1 task_en=$2 task_vi=$3
    if [ ! -t 0 ] || [ -z "$TERM" ] || [ "$TERM" = "dumb" ]; then
        if command -v zenity &> /dev/null; then
            (for i in {1..100}; do echo $i; sleep $(bc -l <<< "$duration/100"); done) | zenity --progress --title="AppHelper" --text="$task_en / $task_vi" --percentage=0 --auto-close --width=350
            return
        fi
    fi
    echo -ne " $task_en / $task_vi ["
    for ((i=0; i<20; i++)); do echo -ne "░"; done
    echo -ne "] 0%\r"
    for ((i=1; i<=20; i++)); do
        sleep $(bc -l <<< "$duration/20")
        echo -ne " $task_en / $task_vi ["
        for ((j=0; j<i; j++)); do echo -ne "█"; done
        for ((j=i; j<20; j++)); do echo -ne "░"; done
        echo -ne "] $((i*5))%\r"
    done
    echo -ne "\n"
}

# --- [4. PACKAGE INSTALLATION] ---
install_zalo_package() {
    show_notification "Step 1/4: Deployment" "Bước 1/4: Cài đặt gói" "Installing zalo-for-linux-bin via yay..." "Đang cài đặt Zalo từ AUR qua yay..."
    show_progress 2 "Syncing package lists" "Đang đồng bộ danh sách gói"

    case "$OS_ID" in
        *arch*|*manjaro*|*biglinux*)
            sudo rm -f /usr/bin/zalo /usr/bin/zalo.bin
            if command -v yay &> /dev/null; then
                yay -S zalo-for-linux-bin --noconfirm --answerclean All --answerdiff None
            else
                echo "[AI LOG] Error: 'yay' is missing." >> "$LOG_FILE"
                return 1
            fi
            ;;
        *)
            echo "[AI LOG] Unsupported distro for AUR installation." >> "$LOG_FILE"
            return 1
            ;;
    esac
}
# --- [5. CORE CONFIGURATION & CLEANUP] ---
run_core_logic() {
    install_zalo_package
    if [ $? -ne 0 ]; then
        ((ERROR_COUNT++))
        return 1
    fi

    show_notification "Step 2/4: Binary Setup" "Bước 2/4: Cấu hình tệp chạy" "Moving binary to /usr/bin/zalo.bin..." "Đang cố định tệp thực thi ngoài vùng quét AppImage..."
    if [ -f "/usr/bin/zalo" ] && [ ! -L "/usr/bin/zalo" ]; then
        sudo mv /usr/bin/zalo /usr/bin/zalo.bin
        sudo chmod 755 /usr/bin/zalo.bin
    fi

    show_notification "Step 3/4: System Tray & Graphics" "Bước 3/4: Khay hệ thống & Đồ họa" "Applying KDE System Tray & Wayland/X11 wrapper..." "Đang tối ưu khay hệ thống và hiển thị Wayland/X11..."
    echo -e "#!/bin/bash\nexport APPIMAGELAUNCHER_DISABLE=1\nexport XDG_CURRENT_DESKTOP=\${XDG_CURRENT_DESKTOP:-KDE}\nexec /usr/bin/zalo.bin --no-sandbox --ozone-platform-hint=auto \"\$@\"" | sudo tee /usr/bin/zalo > /dev/null
    sudo chmod 755 /usr/bin/zalo

    show_notification "Step 4/4: Silent Autostart" "Bước 4/4: Khởi động ẩn cùng máy" "Configuring minimized System Tray autostart..." "Đang thiết lập tự khởi động ẩn xuống khay hệ thống..."
    AUTOS_DIR="$CURRENT_HOME/.config/autostart"
    mkdir -p "$AUTOS_DIR"
    rm -rf "$AUTOS_DIR/"*zalo*.desktop "$AUTOS_DIR/"*Zalo*.desktop

    cat << 'EOF' > "$AUTOS_DIR/zalo-tray.desktop"
[Desktop Entry]
Type=Application
Name=Zalo (System Tray)
Comment=Start Zalo minimized to system tray
Exec=sh -c "sleep 5 && /usr/bin/zalo --hidden"
Icon=zalo
Terminal=false
StartupNotify=false
X-GNOME-Autostart-enabled=true
EOF

    # Tạo thư mục chặn trùng tên để Zalo không thể tự đẻ thêm mục Autostart và không hiện dòng đen trên KDE
    mkdir -p "$AUTOS_DIR/zalo.desktop" "$AUTOS_DIR/zalo.bin.desktop"

    # Dọn dẹp tàn dư của các bản cài cũ (nếu có) và làm mới Menu KDE
    rm -rf "$CURRENT_HOME/Appimage/Zalo.AppImage"
    rm -f "$CURRENT_HOME/.local/share/applications/appimagekit_"*Zalo*.desktop
    command -v kbuildsycoca6 &> /dev/null && kbuildsycoca6 --noincremental >/dev/null 2>&1
    command -v kbuildsycoca5 &> /dev/null && kbuildsycoca5 --noincremental >/dev/null 2>&1

    show_progress 2 "Finalizing setup" "Đang hoàn tất cấu hình"
    echo "[AI LOG] Clean deployment completed with silent System Tray autostart." >> "$LOG_FILE"
}

clean_system() {
    show_notification "Cleanup" "Gỡ bỏ hoàn toàn" "Closing active Zalo processes & System Tray..." "Đang đóng tiến trình Zalo & khay hệ thống trước khi gỡ bỏ..."
    
    # Đóng toàn bộ tiến trình Zalo (kể cả biểu tượng dưới System Tray và AppImage mount)
    pkill -9 -f "zalo.bin" 2>/dev/null
    pkill -9 -f "Zalo.AppImage" 2>/dev/null
    pkill -9 -x "zalo" 2>/dev/null
    sleep 1

    show_progress 2 "Cleaning system" "Đang làm sạch hệ thống"

    AUTOS_DIR="$CURRENT_HOME/.config/autostart"
    rm -rf "$AUTOS_DIR/"*zalo*.desktop "$AUTOS_DIR/"*Zalo*.desktop

    sudo rm -f /usr/bin/zalo /usr/bin/zalo.bin /usr/share/applications/zalo.desktop
    rm -rf "$CURRENT_HOME/Appimage/Zalo.AppImage" "$CURRENT_HOME/.config/Zalo" "$CURRENT_HOME/.config/ZaloData"
    rm -f "$CURRENT_HOME/.local/share/applications/appimagekit_"*Zalo*.desktop

    if command -v yay &> /dev/null; then
        yay -Rns zalo-for-linux-bin --noconfirm
    fi

    command -v kbuildsycoca6 &> /dev/null && kbuildsycoca6 --noincremental >/dev/null 2>&1
    command -v kbuildsycoca5 &> /dev/null && kbuildsycoca5 --noincremental >/dev/null 2>&1
    echo "[AI LOG] Zalo processes terminated and full uninstall completed." >> "$LOG_FILE"
}

# --- [6. INTERACTIVE MENU (GUI & CLI)] ---
if [ -f "/usr/bin/zalo.bin" ] || [ -f "/usr/bin/zalo" ]; then
    ZALO_EXISTS=true
else
    ZALO_EXISTS=false
fi

if [ ! -t 0 ] || [ -z "$TERM" ] || [ "$TERM" = "dumb" ]; then
    if command -v zenity &> /dev/null; then
        if [ "$ZALO_EXISTS" = false ]; then
            GUI_MENU=$(zenity --list --radiolist --title="Zalo Helper v11.0" --column="" --column="Tùy chọn" TRUE "1. Install Zalo" FALSE "3. Exit" --height=200 --width=400)
        else
            GUI_MENU=$(zenity --list --radiolist --title="Zalo Helper v11.0" --column="" --column="Tùy chọn" TRUE "2. Uninstall Zalo" FALSE "3. Exit" --height=200 --width=400)
        fi
        case "$GUI_MENU" in
            *"1."*) run_core_logic; [ $ERROR_COUNT -eq 0 ] && show_notification "SUCCESS" "THÀNH CÔNG" "Zalo installed with 0 errors." "Cài đặt Zalo thành công!" ;;
            *"2."*) clean_system; show_notification "UNINSTALLED" "ĐÃ GỠ BỎ" "Zalo completely removed." "Đã gỡ bỏ hoàn toàn Zalo!" ;;
            *) exit 0 ;;
        esac
    else
        [ "$ZALO_EXISTS" = false ] && run_core_logic
    fi
else
    clear
    echo -e "\033[1;33m========================================================================\033[0m"
    echo -e "\033[1;32m         ZALO LINUX INSTALLER & CLEANUP HELPER (v11.0)                  \033[0m"
    echo -e "\033[1;33m========================================================================\033[0m"
    echo -e " User: \033[1;36m$CURRENT_USER\033[0m | OS: \033[1;36m$OS_NAME\033[0m"
    echo -e "\033[1;33m------------------------------------------------------------------------\033[0m"
    if [ "$ZALO_EXISTS" = false ]; then
        echo -e " (1) \033[1;32mInstall & Configure Zalo\033[0m"
        echo -e " (2) \033[1;30mUninstall Zalo [LOCKED - Not installed]\033[0m"
    else
        echo -e " (1) \033[1;30mInstall Zalo [LOCKED - Already installed]\033[0m"
        echo -e " (2) \033[1;31mUninstall & Clean Zalo Completely\033[0m"
    fi
    echo -e " (3) Exit / Thoát"
    echo -e "\033[1;33m========================================================================\033[0m"
    read -p "Select option / Nhập lựa chọn (1-3): " USER_CHOICE
    case "$USER_CHOICE" in
        1)
            if [ "$ZALO_EXISTS" = true ]; then
                echo -e "\033[0;31mZalo is already installed!\033[0m"
            else
                run_core_logic
                [ $ERROR_COUNT -eq 0 ] && show_notification "SUCCESS" "CÀI ĐẶT THÀNH CÔNG" "Zalo installed with 0 errors." "Cài đặt hoàn tất với 0 lỗi."
            fi
            ;;
        2)
            if [ "$ZALO_EXISTS" = false ]; then
                echo -e "\033[0;31mZalo is not installed!\033[0m"
            else
                clean_system
                show_notification "PURGE SUCCESSFUL" "GỠ BỎ THÀNH CÔNG" "Zalo completely removed." "Đã gỡ bỏ hoàn toàn Zalo."
            fi
            ;;
        3) exit 0 ;;
        *) echo -e "\033[0;31mInvalid selection.\033[0m"; ((ERROR_COUNT++)) ;;
    esac
fi

echo "========================================================================"
echo "LOG END: $(date '+%Y-%m-%d %H:%M:%S') | Total Faults: $ERROR_COUNT"
echo "========================================================================"
