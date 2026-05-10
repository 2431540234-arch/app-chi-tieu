# Ghi Chú Chi Tiết Android App

Cập nhật: 2026-05-10
Phạm vi: Tổng hợp toàn bộ nội dung và trạng thái hiện tại bên trong thư mục `android-app`.

## 1) Danh sách tổng quan cấp cao (`android-app`)
Vị trí thư mục gốc: `android-app/`

- `.gitignore`
- `.gradle/`
- `.idea/`
- `.kotlin/`
- `app/`
- `build/`
- `build.gradle.kts`
- `data/`
- `gradle/`
- `gradle.properties`
- `gradlew`
- `gradlew.bat`
- `local.properties`
- `MainActivity.kt`
- `model/`
- `scripts/`
- `settings.gradle.kts`
- `ui/`
- `utils/`

Giải thích:
- `app/` là Android application module chính.
- `data/`, `model/`, `ui/`, `utils/` đang nằm ngoài cấu trúc chuẩn `app/src/main/...`; vì vậy đã cấu hình `sourceSets` trong `app/build.gradle.kts` để include.
- `.gradle/`, `.idea/`, `.kotlin/`, `build/` là thư mục do tool/build tạo ra.

## 2) Cấu hình module và build

### File: `app/build.gradle.kts`
Vị trí: `android-app/app/build.gradle.kts`

- Đã bật Android application plugin.
- `namespace` / `applicationId`: `com.example.myapplication`.
- Cấu hình SDK:
  - `compileSdk` = 36
  - `minSdk` = 26
  - `targetSdk` = 36
- Java compatibility: 11.
- Có custom `sourceSets`:
  - `src/main/java`
  - `../data`
  - `../model`
  - `../ui`
  - `../utils`
- Dependencies chính gồm:
  - AppCompat, Material, ConstraintLayout, RecyclerView
  - Lifecycle runtime ktx
  - Kotlin stdlib + coroutines
  - DataStore preferences
  - Retrofit + Gson converter

### File: `gradle/libs.versions.toml`
Vị trí: `android-app/gradle/libs.versions.toml`

- Khai báo version cho AGP, Kotlin, AndroidX, Material.
- Đã thêm libs liên quan `lifecycle`, `recyclerview`, `coroutines`, `datastore`.
- Plugin entries có `android-application` và `kotlin-android`.

## 3) Manifest và quyền truy cập

### File: `app/src/main/AndroidManifest.xml`
Vi tri: `android-app/app/src/main/AndroidManifest.xml`

- Permissions:
  - `android.permission.INTERNET`
  - `android.permission.ACCESS_NETWORK_STATE`
- Activities đã khai báo:
  - `.MainActivity` (launcher)
  - `.LoginActivity`
  - `.RegisterActivity`
  - `.ExpenseActivity`

## 4) Nguồn code trong app module (`app/src/main/...`)

### Activities (Java/Kotlin)
Vị trí thư mục: `android-app/app/src/main/java/com/example/myapplication/`

- `MainActivity.kt`
  - Màn hình vào app, điều hướng sang Login/Register.
- `LoginActivity.java`
  - Xử lý form login, validation, intended call `AuthRepository`, hiển thị progress.
  - Thành công thì navigate sang `ExpenseActivity`.
- `RegisterActivity.java`
  - Flow register cơ bản + điều hướng.
- `ExpenseActivity.java`
  - Màn hình danh sách chi tiêu dùng RecyclerView + empty state + FAB.
- `ExpenseAdapter.java`
  - Adapter cho danh sách item chi tiêu.

### Layout XML
Vị trí thư mục: `android-app/app/src/main/res/layout/`

- `activity_main.xml`
  - Landing style hero + card, có CTA Login/Register.
- `activity_login.xml`
  - Login screen: form card, field, button, progress bar.
- `activity_register.xml`
  - Register screen: username/email/password.
- `activity_expenses.xml`
  - Màn hình danh sách chi tiêu: list + loading + empty state + FAB.
- `item_expense.xml`
  - Layout cho từng item chi tiêu.

### Drawables
Vị trí thư mục: `android-app/app/src/main/res/drawable/`

- `bg_auth_card.xml`
- `bg_coin.xml`
- `bg_hero_panel.xml`
- `ic_launcher_background.xml`
- `ic_launcher_foreground.xml`

### Values
Vị trí thư mục: `android-app/app/src/main/res/values/`

- `colors.xml`
- `strings.xml`
- `themes.xml`

- `app_name` = "CoinKeep" (label hiển thị trên launcher / hành vi ứng dụng)

Thư mục resource chuẩn khác:
- `android-app/app/src/main/res/mipmap-anydpi/`
- `android-app/app/src/main/res/mipmap-hdpi/`
- `android-app/app/src/main/res/mipmap-mdpi/`
- `android-app/app/src/main/res/mipmap-xhdpi/`
- `android-app/app/src/main/res/mipmap-xxhdpi/`
- `android-app/app/src/main/res/mipmap-xxxhdpi/`
- `android-app/app/src/main/res/values-night/`
- `android-app/app/src/main/res/xml/`

## 5) Data layer (`android-app/data`)

### API
Vị trí thư mục: `android-app/data/api/`

- `AuthApi.kt`
  - Endpoints auth (`login`, `register`) + request/response DTOs.
- `ExpenseApi.kt`
  - Endpoints CRUD cho expense.
- `RetrofitInstance.kt`
  - Singleton Retrofit, cấu hình base URL + converter.
- `AuthInterceptor.kt`
  - Inject `Authorization` header thông qua in-memory `TokenHolder`.

### Repository
Vị trí thư mục: `android-app/data/repository/`

- `AuthRepository.kt`
  - Gọi `AuthApi` để login/register.
- `ExpenseRepository.kt`
  - Gọi `ExpenseApi` để list/create/get/delete.

### Storage
Vị trí thư mục: `android-app/data/storage/`

- `SecureStorage.kt`
  - Dùng DataStore preferences để lưu/đọc/xóa token.

## 6) Domain model (`android-app/model`)
Vị trí thư mục: `android-app/model/`

- `Expense.kt`
- `User.kt`

## 7) UI package (Compose/MVVM) (`android-app/ui`)
Vị trí thư mục: `android-app/ui/`

- `ui/components/ExpenseItem.kt`
- `ui/navigation/NavGraph.kt`
- `ui/screen/auth/LoginScreen.kt`
- `ui/screen/auth/LoginViewModel.kt`
- `ui/screen/expense/ExpenseScreen.kt`
- `ui/screen/expense/ExpenseState.kt`
- `ui/screen/expense/ExpenseViewModel.kt`

Ghi chú:
- Hiện tại tồn tại song song 2 hướng UI:
  - Activity/XML flow trong `app/src/main/...`
  - Compose/MVVM flow trong `ui/...`

## 8) Utils và scripts

### Utils
Vị trí: `android-app/utils/Constants.kt`

- `BASE_URL = "http://10.0.2.2:8080/"`

### Scripts
Vị trí: `android-app/scripts/find_emulator.ps1`

- Script hỗ trợ tìm emulator trong máy.

## 9) Trạng thái hiện tại

Đã hoàn thành ở phía Android client:
- Networking với Retrofit + API interfaces.
- Repository cho auth/expense.
- Token storage.
- Màn hình Main/Login/Register/Expense + XML layout.
- RecyclerView adapter và khung danh sách expense.
- Manifest + network permissions.

Vấn đề kỹ thuật đang tồn tại:
- Code đang mix Java/Kotlin và source layout đang tách nhiều thư mục.
- Build gần đây báo unresolved references ở Java code khi gọi package Kotlin/coroutines/lifecycle.
- Điểm rủi ro chính: Java/Kotlin interop + tính đồng nhất vị trí source files.

## 10) Hướng chuẩn hóa để ổn định
- Chọn 1 UI stack chính:
  - Option A: giữ Activity/XML và đưa toàn bộ business/data code vào `app/src/main/java|kotlin`.
  - Option B: giữ Compose flow và loại bỏ Activity/XML flow bị trùng.
- Giữ một source root nhất quán trong app module.
- Chuẩn hóa async calls trong Java activities (hoặc convert sang Kotlin).

## 11) Bản đồ vị trí nhanh
- App module: `android-app/app/`
- Network/API: `android-app/data/api/`
- Repositories: `android-app/data/repository/`
- Storage: `android-app/data/storage/`
- Models: `android-app/model/`
- Compose UI: `android-app/ui/`
- Constants: `android-app/utils/Constants.kt`

---
Nếu cần, có thể mở rộng note này theo dạng file-by-file chi tiết hơn nữa (mô tả input/output, dependency, và luồng dữ liệu).

## Recent changes

- Đã đặt tên ứng dụng `app_name` = "CoinKeep" trong `app/src/main/res/values/strings.xml`.
- Thêm `TextView` hiển thị tên app ở vùng hero trong `app/src/main/res/layout/activity_main.xml` (id: `tvAppName`, dùng `@string/app_name`).

Ghi chú nhanh: nếu muốn hiển thị tên theo font riêng hoặc đặt gần biểu tượng coin, mình có thể điều chỉnh `activity_main.xml` (kích thước, margin, fontFamily hoặc chuyển sang ConstraintLayout positioning).
