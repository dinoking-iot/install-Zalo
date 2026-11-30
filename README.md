
🚀 Universal Linux App & Gaming Helper – Zalo Installer (v10.3)

Bộ công cụ tự động hóa cài đặt, tối ưu đồ họa và dọn dẹp Zalo hoàn chỉnh trên Linux (tối ưu riêng cho BigLinux, Manjaro, Arch Linux và người dùng mới).
An automated Bash script to deploy, patch graphics compatibility, and cleanly uninstall Zalo on Arch-based Linux distributions.

🌟 Vấn đề được giải quyết (Why This Script?)

Khi cài đặt Zalo trên các bản phân phối nhân Arch/Manjaro/BigLinux, người dùng thường gặp phải các lỗi khó chịu:

• ❌ Xung đột AppImageLauncher: Liên tục hiện hộp thoại hỏi di chuyển tệp mỗi lần khởi động ứng dụng.

• ❌ Trùng lặp biểu tượng trên Start Menu: Sinh ra 2 lối tắt Zalo cùng lúc gây rối mắt.

• ❌ Lỗi đồ họa trên Wayland / KDE Plasma: Màn hình đen, nhấp nháy hoặc tự thoát ứng dụng.

• ❌ Thao tác phức tạp cho người mới: Phải cấu hình phân quyền và biến môi trường thủ công qua nhiều bước.

✨ Tính năng nổi bật (Key Features)


Tính năng	Mô tả chi tiết

🖥️ Giao diện kép (GUI + CLI)	Tự động mở cửa sổ đồ họa Zenity khi nhấp đúp chuột, hoặc hiển thị thanh tiến trình màu sắc khi chạy qua Terminal.

🧹 Dọn dẹp lối tắt trùng (v10.2)	Tự động quét xóa shortcut thừa (trước và sau khi cài) và làm mới cache menu KDE (kbuildsycoca6) ngay lập tức.

🛡️ Vô hiệu hóa AppImageLauncher	Ghi đè tệp cấu hình appimagelauncher.cfg và biến môi trường APPIMAGELAUNCHER_DISABLE=1.

🎨 Tối ưu hiển thị X11 / Wayland	Bọc tệp thực thi với cờ --ozone-platform=x11 và --no-sandbox giúp Zalo vận hành ổn định, không crash.

🗑️ Gỡ cài đặt tận gốc	Tích hợp tùy chọn (2) xóa sạch gói AUR, tệp nhị phân, dữ liệu cấu hình và làm mới lại Start Menu.

🔒 Bảo vệ an toàn hệ thống	Tự động ngăn chặn chạy bằng quyền root/sudo để tránh lỗi biên dịch makepkg, đồng thời ghi nhật ký (logs/) chi tiết.


📥 Hướng dẫn cài đặt & Sử dụng (Installation & Usage)


Cách 1: Cài đặt nhanh qua Terminal (Khuyên dùng)

Mở Terminal và chạy lần lượt các lệnh sau bằng tài khoản người dùng bình thường (không dùng sudo):
```bash
# 1. Tải mã nguồn về máy
git clone https://github.com/dinoking-iot
cd install-Zalo

# 2. Cấp quyền thực thi và chạy script
chmod +x zalo.sh
bash zalo.sh
```

Cách 2: Tải trực tiếp tệp zalo.sh

1. Nhấn vào tệp zalo.sh ở danh sách phía trên và chọn nút Download raw file.
2. Mở Terminal tại thư mục chứa tệp vừa tải về (Downloads).
3. Chạy lệnh:
4. 
```bash
bash zalo.sh
```

🎮 Bảng điều khiển chức năng (Menu Options)

Khi khởi chạy, script sẽ tự động kiểm tra trạng thái Zalo trên máy để khóa/mở các tùy chọn tương ứng:

• (1) Install & Configure App Environment: Tải gói zalo-for-linux-bin qua yay, cấu hình chặn AppImageLauncher, tối ưu đồ họa và dọn dẹp lối tắt trùng.

• (2) Uninstall & Clear Application Framework: Gỡ bỏ hoàn toàn Zalo, xóa cấu hình dư thừa và làm mới Start Menu.

• (3) Exit Framework Engine: Thoát chương trình an toàn.


⚠️ Lưu ý quan trọng (Notes)

• Không chạy bằng quyền root hoặc sudo ./zalo.sh: Công cụ yay / makepkg trên hệ điều hành Arch/BigLinux yêu cầu chạy bằng tài khoản người dùng thường (script sẽ tự hỏi mật khẩu sudo ở những bước cần thiết).
• Yêu cầu hệ thống: Đã cài đặt sẵn yay (có sẵn mặc định trên BigLinux và hầu hết các bản Manjaro/Arch).

🤝 Đóng góp & Báo lỗi (Contributing)

Mọi ý kiến đóng góp hoặc báo lỗi trên các môi trường Desktop khác nhau (KDE, GNOME, XFCE...) đều được hoan nghênh! Vui lòng mở Issue hoặc gửi Pull Request trực tiếp tại kho lưu trữ này.

Download


https://github.com/dinoking-iot/install-Zalo/releases/tag/installZaloV10.3
