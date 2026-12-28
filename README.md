<div align="center">
  <h1>💬 install-Zalo</h1>
  <p>
    <img src="https://img.shields.io/badge/Platform-Arch_%7C_Manjaro_%7C_BigLinux-1793D1?style=for-the-badge&logo=archlinux&logoColor=white" alt="Platform" />
    <img src="https://img.shields.io/badge/Desktop-KDE_Plasma_Wayland%2FX11-1D99F3?style=for-the-badge&logo=kde&logoColor=white" alt="Desktop" />
    <img src="https://img.shields.io/github/v/release/dinoking-iot/install-zalo?style=for-the-badge&label=Version&color=blue&display_name=release" alt="Version" />
    <img src="https://img.shields.io/badge/UI-Zenity_GUI_%2B_CLI-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white" alt="UI" />
    <img src="https://img.shields.io/badge/Sudo-Not_Required-orange?style=for-the-badge" alt="Sudo" />
  </p>
</div>

> **EN:** An automated shell utility that installs, configures system tray behavior, and cleanly removes the Zalo messaging client on Arch-based Linux distributions.  
> **VI:** Công cụ tự động hóa giúp cài đặt, tối ưu hoạt động trên khay hệ thống và gỡ bỏ triệt để ứng dụng nhắn tin Zalo trên các bản phân phối nhân Arch.

---

## 📊 Technical Specs / Thông số kỹ thuật

- **Target Systems / Hệ điều hành:** Arch Linux, Manjaro, and BigLinux *(Hỗ trợ các bản phân phối nhân Arch như Manjaro và BigLinux)*
- **Display Servers / Môi trường hiển thị:** KDE Plasma on both Wayland and X11 *(Tương thích mượt mà cả Wayland và X11 trên KDE Plasma)*
- **Execution Mode / Chế độ giao diện:** Zenity GUI on double-click or colored CLI progress bar *(Cửa sổ đồ họa Zenity khi nhấp đúp hoặc thanh tiến trình màu trên Terminal)*
- **User Privilege / Quyền thực thi:** Standard user account only, no sudo *(Chạy bằng tài khoản người dùng bình thường, không dùng sudo)*

---

## ✨ Key Highlights / Điểm nổi bật

- **Single Menu Icon / Không trùng lặp biểu tượng:** Places the binary outside AppImage scanner folders so your application launcher displays only one clean entry. *(Đặt tệp thực thi ngoài vùng quét của AppImageLauncher giúp Start Menu chỉ hiện duy nhất một lối tắt.)*
- **Silent Tray Startup / Khởi động ẩn xuống khay:** Registers a single autostart entry that launches the app minimized in the background without popping up windows at login. *(Tạo một mục tự khởi động duy nhất giúp ứng dụng chạy ngầm dưới khay hệ thống mà không bật cửa sổ làm phiền.)*
- **Plasma Integration / Tương thích sâu KDE Plasma:** Sets desktop environment flags automatically so closing the main window minimizes smoothly to the system tray. *(Tự động khai báo biến môi trường hiển thị giúp việc thu nhỏ cửa sổ xuống khay hệ thống hoạt động trơn tru.)*
- **Complete Uninstallation / Gỡ bỏ tận gốc:** Terminates all background processes before removing installed packages, startup entries, and cached menu shortcuts. *(Dừng toàn bộ tiến trình chạy ngầm trước khi xóa gói cài đặt, mục tự khởi động và làm mới danh sách ứng dụng.)*

---

<div align="center">
  <a href="https://github.com/dinoking-iot/install-Zalo/releases/latest">
    <img src="https://img.shields.io/badge/DOWNLOAD_LATEST_SCRIPT-GitHub_Releases-2ea44f?style=for-the-badge&logo=github&logoColor=white" alt="Download Latest Script" />
  </a>
</div>

---

## 🚀 Installation Guide / Hướng dẫn cài đặt

1. **Download Package / Tải gói cài đặt:** Grab the latest `zalo.sh` script from the **Releases** section on the right sidebar, or clone the repository using a normal user account: *(Tải tệp `zalo.sh` mới nhất ở mục Releases phía cột bên phải, hoặc sao chép mã nguồn bằng tài khoản người dùng thường:)*
   ```bash
   git clone https://github.com/dinoking-iot/install-Zalo.git && cd install-Zalo
   
2. Run Installer / Khởi chạy trình cài đặt: Make the script executable and run it without sudo: (Cấp quyền thực thi và chạy kịch bản không cần sudo:)

`chmod +x zalo.sh && bash zalo.sh`

4. Select Action / Chọn thao tác: Press 1 to install and configure system tray autostart, or press 2 to close running processes and uninstall completely. (Chọn phím 1 để cài đặt và cấu hình tự khởi động ẩn, hoặc chọn phím 2 để tắt ứng dụng và gỡ bỏ hoàn toàn.)
   
  
🤝 Community & Feedback / Cộng đồng & Phản hồi

• Developer / Tác giả: dinoking

• Issue Reports / Báo cáo sự cố: Share your distro version and desktop environment details on GitHub Issues or with the community at facebook.com/biglinuxviet. (Gửi thông tin phiên bản hệ điều hành và giao diện đang dùng tại mục GitHub Issues hoặc nhóm hỗ trợ trên Facebook.)

If you find this project helpful, please click Star at the top to support future updates! / Nếu thấy dự án hữu ích, hãy nhấn Star ở góc trên để ủng hộ các bản cập nhật tiếp theo!
