# Hướng Dẫn Cài Đặt và Chạy Ứng Dụng End-User Flutter

## 📋 Mục Lục

1. [Giới Thiệu](#giới-thiệu)
2. [Yêu Cầu Hệ Thống](#yêu-cầu-hệ-thống)
3. [Cài Đặt Flutter](#cài-đặt-flutter)
4. [Cài Đặt Dự Án](#cài-đặt-dự-án)
5. [Chạy Ứng Dụng](#chạy-ứng-dụng)
6. [Xử Lý Lỗi Thường Gặp](#xử-lý-lỗi-thường-gặp)

---

## 🎯 Giới Thiệu

Đây là ứng dụng **End-User** trong hệ thống phân tích cảm xúc (Sentiment Analysis) cho các đánh giá game. Ứng dụng được xây dựng bằng **Flutter** để hỗ trợ đa nền tảng (Web, macOS).

### Tính năng chính:

- 🎮 Tìm kiếm và xem danh sách game
- 📝 Xem chi tiết game và các đánh giá
- 🏷️ Hiển thị nhãn sentiment (Positive/Negative) cho mỗi đánh giá
- ✍️ Viết đánh giá mới về game
- 📊 Xem thống kê tổng hợp về game

**Lưu ý:** Phiên bản hiện tại sử dụng **mock backend** (dữ liệu từ `database.json`) để demo chức năng.

---

## 💻 Yêu Cầu Hệ Thống

### Hệ điều hành:

- macOS 10.14 hoặc mới hơn
- Windows 10 hoặc mới hơn
- Linux (Ubuntu 20.04 trở lên)

### Phần mềm cần thiết:

- **Flutter SDK:** >= 3.5.4
- **Dart SDK:** >= 3.5.4
- **IDE:** Visual Studio Code

---

## 🛠️ Cài Đặt Flutter

### macOS

1. **Tải Flutter SDK:**

   ```bash
   # Sử dụng Homebrew (khuyên dùng)
   brew install flutter

   # Hoặc tải thủ công từ:
   # https://docs.flutter.dev/get-started/install/macos
   ```

2. **Thêm Flutter vào PATH:** (nếu cài thủ công)

   ```bash
   export PATH="$PATH:`pwd`/flutter/bin"
   ```

3. **Kiểm tra cài đặt:**

   ```bash
   flutter doctor
   ```

   **Nếu không cài đặt app macOS thì bỏ qua bước này**

4. **Cài đặt Xcode**

   - Tải Xcode từ App Store
   - Chạy: `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`
   - Chấp nhận license: `sudo xcodebuild -runFirstLaunch`

5. **Cài đặt CocoaPods:**
   ```bash
   sudo gem install cocoapods
   ```

---

## 📦 Cài Đặt Dự Án

### Bước 1: Clone hoặc tải mã nguồn

```bash
# Di chuyển đến thư mục chứa dự án
cd /đường/dẫn/đến/sentiment-analysis/end_user_flutter
```

### Bước 2: Cài đặt dependencies

```bash
# Tải và cài đặt tất cả packages
flutter pub get
```

### Bước 3: Generate code

Dự án sử dụng code generation cho JSON serialization và assets. Chạy lệnh sau:

```bash
# Generate model classes và assets
dart run build_runner build --delete-conflicting-outputs
```

**Giải thích:**

- `build_runner`: Tạo các file `.g.dart` từ annotations
- `--delete-conflicting-outputs`: Xóa file cũ nếu có conflict

### Bước 4: Generate Flutter assets

```bash
# Generate asset classes (màu sắc, hình ảnh, SVG)
flutter pub run flutter_gen_runner
```

### Bước 5: Kiểm tra cấu hình

```bash
# Xem các thiết bị có sẵn
flutter devices

# Kiểm tra lỗi
flutter analyze
```

---

## 🚀 Chạy Ứng Dụng

### Chạy trên Web (Khuyên dùng cho demo)

```bash
# Chạy trên Chrome
flutter run -d chrome

# Hoặc build production
flutter build web
```

Sau khi build, mở file `build/web/index.html` trên trình duyệt.

### Chạy trên macOS Desktop

```bash
# Chạy debug mode
flutter run -d macos

# Hoặc build production
flutter build macos
```

File `.app` sẽ nằm trong `build/macos/Build/Products/Release/`.

### Chạy trên Windows Desktop

```cmd
# Chạy debug mode
flutter run -d windows

# Hoặc build production
flutter build windows
```

### Chạy trên Mobile (iOS/Android)

```bash
# iOS Simulator
flutter run -d ios

# Android Emulator
flutter run -d android
```

### Chạy với Hot Reload

Trong khi ứng dụng đang chạy ở debug mode:

- Nhấn `r` để hot reload (reload nhanh)
- Nhấn `R` để hot restart (restart toàn bộ)
- Nhấn `q` để thoát

---

## 🔍 Cấu Trúc Dự Án

```
end_user_flutter/
├── lib/
│   ├── main.dart                      # Entry point
│   ├── blocs/                         # BLoC state management
│   │   ├── home_bloc.dart
│   │   ├── home_event.dart
│   │   └── home_state.dart
│   ├── services/                      # Mock API service layer
│   │   └── mock_api_service.dart
│   ├── repositories/                  # Repository pattern
│   │   └── game_repository.dart
│   ├── models/                        # Data models
│   │   ├── game_item.dart
│   │   └── game_item.g.dart
│   ├── screens/                       # UI screens
│   │   ├── home_screen.dart
│   │   └── game_detail_screen.dart
│   ├── widgets/                       # Reusable widgets
│   ├── constants/                     # Constants & mock data
│   │   └── database.json              # Mock database
│   └── gen/                           # Generated code
├── assets/                            # Static assets
├── pubspec.yaml                       # Dependencies
└── README.md
```

---

## 🎨 Tính Năng Đã Implement

### 1. Mock Backend Service

- ✅ Simulates REST API calls
- ✅ Load data from `database.json`
- ✅ Supports search, filtering, pagination
- ✅ Mock review submission

### 2. API Endpoints được Simulate

| Endpoint                   | Chức năng                      |
| -------------------------- | ------------------------------ |
| `GET /games`               | Lấy danh sách game với filters |
| `GET /games/{id}`          | Lấy chi tiết game              |
| `GET /games/{id}/reviews`  | Lấy danh sách reviews          |
| `POST /games/{id}/reviews` | Submit review mới              |
| `GET /games/{id}/stats`    | Lấy thống kê game              |

### 3. Architecture Pattern

- **BLoC Pattern:** Quản lý state
- **Repository Pattern:** Abstraction layer cho data access
- **Clean Architecture:** Tách biệt UI, business logic, và data

---

## ❗ Xử Lý Lỗi Thường Gặp

### 1. Lỗi: "Flutter command not found"

**Nguyên nhân:** Flutter chưa được thêm vào PATH.

**Giải pháp:**

```bash
# macOS/Linux
export PATH="$PATH:[FLUTTER_SDK_PATH]/bin"

# Thêm vào ~/.bashrc hoặc ~/.zshrc để permanent
```

### 2. Lỗi: "Unable to find git in your PATH"

**Giải pháp:**

```bash
# macOS
brew install git

# Ubuntu
sudo apt-get install git

# Windows: Tải Git từ https://git-scm.com
```

### 3. Lỗi: Build runner fails

**Giải pháp:**

```bash
# Xóa cache và rebuild
flutter clean
flutter pub get
dart run build_runner clean
dart run build_runner build --delete-conflicting-outputs
```

### 4. Lỗi: "No devices found"

**Giải pháp:**

```bash
# Kiểm tra devices
flutter devices

# Web: Enable web support
flutter config --enable-web

# macOS: Enable desktop support
flutter config --enable-macos-desktop
```

### 5. Lỗi: CocoaPods không hoạt động (macOS)

**Giải pháp:**

```bash
# Reinstall CocoaPods
sudo gem uninstall cocoapods
sudo gem install cocoapods

# Clear cache
cd end_user_flutter/macos
rm -rf Pods
pod install
```

### 6. Lỗi: "Missing database.json"

**Giải pháp:**
Đảm bảo file `lib/constants/database.json` tồn tại và được khai báo trong `pubspec.yaml`:

```yaml
flutter:
  assets:
    - lib/constants/
```

---

**Phiên bản:** 1.0.0  
**Ngày cập nhật:** 10/12/2025  
**Tác giả:** ISTeam - Sentiment Analysis Project
