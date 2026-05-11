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

---

## 12) Thiết Kế Lại Màn Hình Auth (10/05/2026)

### Tổng Quan
Thiết kế lại hoàn toàn màn hình đăng nhập và đăng ký với nền xanh mới, bố cục thẻ hiện đại và UX cải thiện.

### Những Thay Đổi Chi Tiết

#### Layout Files
- **activity_login.xml** - Thiết kế lại hoàn toàn
  - Nền: `@color/figma_green` (xanh lá cây thay vì drawable)
  - Nút quay lại: `ImageView` (ic_back_arrow)
  - Tiêu đề: "Hello Welcome Back" (26sp, đậm, trắng)
  - Phụ đề: "You have a account" (13sp, trắng)
  - Thẻ trắng: wrap_content height, 16dp border radius, không có elevation
  - 2 trường nhập: Email, Password (EditText với đường gạch chân 2dp)
  - Nút: "Login" (55dp height, 28dp radius, chữ trắng trên xanh)
  - Link: "Don't have account? Register" (xanh #3D5AFE)
  - Trang trí: Hình ảnh tiền xu (100dp, góc dưới-phải, offset -20dp)

- **activity_register.xml** - Cùng thiết kế như login
  - 3 trường nhập: Username, Email, Password
  - Văn bản nút: "Register"
  - Link: "You have a account? Sign in"
  - Cùng nền xanh và kiểu card

#### Java Files
- **LoginActivity.java**
  - Thay đổi từ `ImageButton` thành `ImageView` (btnBack)
  - Thay đổi trường nhập: `TextInputEditText` → `EditText` (etEmail, etPassword)
  - Thay đổi ID nút: `btnLogin` → `btnLoginSubmit`
  - Xóa `ProgressBar`
  - Cập nhật ID link: `txtRegisterLink` → `tvGoToRegister`
  - Đơn giản hóa luồng đăng nhập (offline tạm thời)

- **RegisterActivity.java**
  - Thay đổi từ `ImageButton` thành `ImageView` (btnBack)
  - Cập nhật ID nút: `btnRegister` → `btnRegisterSubmit`
  - Cập nhật ID nhập: `inputUsername/inputEmail/inputPassword` → `etUsername/etEmail/etPassword`
  - Cập nhật ID link: `txtSignInLink` → `tvGoToLogin`
  - Thêm kiểm tra form (tất cả trường bắt buộc)
  - Thêm logic điều hướng

#### Tài Nguyên Drawable Được Tạo
- **ic_back_arrow.xml** - Biểu tượng mũi tên trái (Material Design)
- **ic_email.xml** - Biểu tượng phong bao
- **ic_lock.xml** - Biểu tượng khóa
- **ic_person.xml** - Biểu tượng người dùng

### Xây Dựng & Triển Khai
- ✅ BUILD SUCCESSFUL (đăng nhập)
- ✅ BUILD SUCCESSFUL (đăng ký)
- ✅ Cài đặt trên Pixel_5(AVD) - 11

### Các Tính Năng Thiết Kế Chính
- **Màu Sắc**: 
  - Xanh chính: `@color/figma_green` (#34C759)
  - Văn bản: Trắng (tiêu đề), #555555 (nhập), #A0A0A0 (gợi ý)
  - Link: #3D5AFE (xanh dương)
  - Đường phân cách: #555555 (2dp chiều cao)

- **Typography**:
  - Tiêu đề: 26sp đậm trắng
  - Phụ đề: 13sp trắng
  - Nhập: 14sp
  - Link: 12sp

- **Khoảng Cách**:
  - Padding card: 24dp ngang, 32dp dọc
  - Top margin (tiêu đề đến btnBack): 48dp
  - Khoảng cách nhập: 20dp giữa các trường (trừ đầu tiên)
  - Top margin nút: 40dp
  - Top margin link: 24dp

- **Thành Phần**:
  - Card radius: 16dp
  - Button radius: 28dp
  - Button height: 55dp
  - Icon sizes: 20dp

### Các ID Chính
**LoginActivity:**
- btnBack (ImageView)
- tvTitle, tvSubtitle (TextView)
- etEmail, etPassword (EditText)
- btnLoginSubmit (MaterialButton)
- tvGoToRegister (TextView - link)

**RegisterActivity:**
- btnBack (ImageView)
- tvTitle, tvSubtitle (TextView)
- etUsername, etEmail, etPassword (EditText)
- btnRegisterSubmit (MaterialButton)
- tvGoToLogin (TextView - link)

### Kiểm Tra Điều Hướng
1. **Login → Register**: Nhấn link "Don't have account?" → Mở RegisterActivity
2. **Register → Login**: Nhấn link "Sign in" → Mở LoginActivity
3. **Back**: ImageView btnBack → Gọi finish()
4. **Form Validation**: 
   - Login: Email & Password bắt buộc
   - Register: Username & Email & Password bắt buộc
   - Toast nếu trống

### Thay Đổi So Với Phiên Bản Cũ
| Thành Phần | Cũ | Mới |
|-----------|-----|-----|
| Nền | bg_hero_panel drawable | @color/figma_green |
| Back Button | ImageButton 36dp | ImageView wrap_content |
| Input | TextInputEditText | EditText |
| Button IDs | btnLogin / btnRegister | btnLoginSubmit / btnRegisterSubmit |
| Link IDs | txtRegisterLink / txtSignInLink | tvGoToRegister / tvGoToLogin |
| Card Layout | ScrollView fixed 360dp/390dp | wrap_content linear |
| ProgressBar | Có | Không |
| Form Check | Không | Có |

### Lưu Ý Kỹ Thuật
- Các Icon (ic_back_arrow, ic_email, ic_lock, ic_person) được tạo dưới dạng Vector XML
- Màu sắc sử dụng color resources (@color/figma_green)
- LinearLayout dùng để căn giữa và sắp xếp các thành phần
- Tint được áp dụng trên ImageView để thay đổi màu icon
- TextColorHint để đặt màu gợi ý của EditText

### Quy Trình Build & Deploy
```bash
# Xây dựng Debug APK
.\gradlew :app:assembleDebug

# Cài đặt trên emulator
.\gradlew :app:installDebug
```

### Trạng Thái Kiểm Tra
✅ Cả 2 màn hình đều biên dịch và cài đặt trên trình giả lập
✅ Điều hướng: Đăng nhập ↔ Đăng ký ↔ Nút quay lại hoạt động
✅ Kiểm tra form đang hoạt động
✅ Giao diện phù hợp với thông số kỹ thuật thiết kế

### Tiếp Theo
- Implement backend API cho login/register
- Thêm biểu tượng loading/spinner khi đang xác thực
- Thêm validation email format
- Xử lý lỗi từ server (duplicate user, invalid credentials, etc.)
- Lưu authentication token (SharedPreferences hoặc DataStore)
- Tạo SplashScreen để kiểm tra đã login hay chưa
