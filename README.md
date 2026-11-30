# 🚀 Zalo Linux Installer & Cleanup Helper (v10.9)


> **Công cụ tự động hóa cài đặt, tối ưu hiển thị & khay hệ thống (System Tray), tự động khởi động ẩn cùng máy và dọn dẹp Zalo triệt để trên BigLinux / Manjaro / Arch Linux.**

---

## ✨ Tính năng nổi bật (v10.9)

* 🎯 **Không trùng lặp lối tắt Start Menu:** Cố định tệp nhị phân tại `/usr/bin/zalo.bin` (ngoài vùng quét của AppImageLauncher), đảm bảo Start Menu chỉ có **1 icon Zalo duy nhất**.
* 🔔 **Tự động khởi động ẩn xuống System Tray:** Tạo duy nhất 1 mục `Zalo (System Tray)` trong Autostart để tự mở ngầm khi khởi động máy mà không bật cửa sổ làm phiền.
* 🎨 **Tương thích KDE Plasma (Wayland & X11):** Khai báo `XDG_CURRENT_DESKTOP` và `--ozone-platform-hint=auto` giúp thu nhỏ mượt mà xuống khay hệ thống.
* 🖥️ **Giao diện kép (GUI + CLI):** Tự động mở cửa sổ đồ họa **Zenity** khi nhấp đúp chuột, hoặc hiển thị thanh tiến trình màu sắc khi chạy qua Terminal.
* 🛑 **Gỡ cài đặt tận gốc:** Tự động đóng toàn bộ tiến trình Zalo chạy ngầm dưới System Tray trước khi gỡ gói AUR, xóa Autostart và làm mới Start Menu.

---

## 📥 Hướng dẫn cài đặt & Sử dụng

Mở Terminal bằng **tài khoản người dùng bình thường** *(không dùng `sudo`)* và chạy:

```bash
git clone https://github.com/dinoking-iot/
cd install-Zalo
chmod +x zalo.sh && bash zalo.sh
```

* Chọn **`(1)`** để cài đặt và cấu hình tự động.
* Chọn **`(2)`** để đóng Zalo và gỡ bỏ hoàn toàn khỏi hệ thống.

https://github.com/dinoking-iot/install-Zalo/releases/tag/installZaloV10.9
