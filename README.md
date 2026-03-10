# flutter_boilerplate_setup

A Flutter boilerplate project with Clean Architecture structure and Flavor configuration.

## Konfigurasi Flavor (Dev & Prod)

Project ini dikonfigurasi dengan dua flavor/environment:
- **Dev**: Environment untuk development dengan debug logging
- **Prod**: Environment untuk production

### Struktur File Flavor

```
lib/
├── core/
│   └── config/
│       └── app_config.dart      # Konfigurasi aplikasi per flavor
├── main.dart                    # Entry point utama
├── main_dev.dart                # Entry point untuk flavor dev
└── main_prod.dart               # Entry point untuk flavor prod
```

### 1. App Config (`app_config.dart`)

File ini berisi konfigurasi aplikasi yang berbeda untuk setiap flavor:

```dart
enum Flavor { dev, prod }

class AppConfig {
  final Flavor flavor;
  final String appName;
  final String apiBaseUrl;
  final bool enableLogging;
  
  // ... methods
}
```

**Konfigurasi per Flavor:**

| Property | Dev | Prod |
|----------|-----|------|
| **appName** | Flutter Boilerplate (DEV) | Flutter Boilerplate |
| **apiBaseUrl** | https://api-dev.example.com | https://api.example.com |
| **enableLogging** | true | false |
| **applicationId (Android)** | com.example.flutter_boilerplate_setup.dev | com.example.flutter_boilerplate_setup |
| **bundleId (iOS)** | com.example.flutterBoilerplateSetup.dev | com.example.flutterBoilerplateSetup |

### 2. Konfigurasi Android

#### File yang Dimodifikasi:
- `android/app/build.gradle.kts` - Definisi product flavors
- `android/app/src/main/AndroidManifest.xml` - Label app menggunakan resource string

#### Product Flavors di `build.gradle.kts`:

```kotlin
flavorDimensions += "environment"
productFlavors {
    create("dev") {
        dimension = "environment"
        applicationIdSuffix = ".dev"
        versionNameSuffix = "-dev"
        resValue("string", "app_name", "Flutter Boilerplate (DEV)")
    }
    create("prod") {
        dimension = "environment"
        resValue("string", "app_name", "Flutter Boilerplate")
    }
}
```

**Penjelasan:**
- `flavorDimensions`: Mendefinisikan dimensi flavor (environment)
- `applicationIdSuffix`: Menambahkan suffix pada application ID untuk flavor dev
- `versionNameSuffix`: Menambahkan suffix pada version name untuk memudahkan identifikasi
- `resValue`: Mendefinisikan resource string untuk nama aplikasi

#### Build Variants Android:
- `devDebug` - Development + Debug build
- `devRelease` - Development + Release build  
- `prodDebug` - Production + Debug build
- `prodRelease` - Production + Release build

### 3. Konfigurasi iOS

#### File yang Dibuat:
```
ios/Flutter/
├── Debug-dev.xcconfig        # Config untuk dev debug
├── Debug-prod.xcconfig       # Config untuk prod debug
├── Release-dev.xcconfig      # Config untuk dev release
└── Release-prod.xcconfig     # Config untuk prod release
```

#### Catatan Penting Path XCConfig

- File custom xcconfig **harus berada di** `ios/Flutter/`
- Referensi di `ios/Runner.xcodeproj/project.pbxproj` harus menunjuk ke:
  - `Flutter/Debug-dev.xcconfig`
  - `Flutter/Debug-prod.xcconfig`
  - `Flutter/Release-dev.xcconfig`
  - `Flutter/Release-prod.xcconfig`
- Jika referensinya mengarah ke root `ios/` (mis. `Debug-dev.xcconfig` tanpa prefix `Flutter/`), Xcode bisa gagal mendeteksi konfigurasi flavor

#### Isi XCConfig Files:

Setiap file xcconfig mendefinisikan:
- `FLUTTER_TARGET`: Entry point Dart yang akan digunakan
- `PRODUCT_BUNDLE_IDENTIFIER`: Bundle identifier iOS
- `PRODUCT_NAME`: Nama produk
- `DISPLAY_NAME`: Nama yang ditampilkan di home screen

**Contoh `Debug-dev.xcconfig`:**
```xcconfig
#include "Debug.xcconfig"

FLUTTER_TARGET=lib/main_dev.dart
PRODUCT_BUNDLE_IDENTIFIER=com.example.flutterBoilerplateSetup.dev
PRODUCT_NAME=Flutter Boilerplate (DEV)
DISPLAY_NAME=Flutter Boilerplate (DEV)
```

#### Info.plist Configuration

File `ios/Runner/Info.plist` sudah dikonfigurasi untuk menggunakan variable `$(DISPLAY_NAME)` yang didefinisikan di xcconfig files:

```xml
<key>CFBundleDisplayName</key>
<string>$(DISPLAY_NAME)</string>
```

Dengan konfigurasi ini, nama aplikasi di home screen akan berubah sesuai flavor:
- **Dev**: "Flutter Boilerplate (DEV)"
- **Prod**: "Flutter Boilerplate"

#### Setup iOS Schemes di Xcode

**PENTING**: Anda perlu membuat schemes di Xcode secara manual.

1. **Buka project di Xcode:**
   ```bash
   open ios/Runner.xcworkspace
   ```

2. **Duplicate Scheme untuk Dev:**
   - Klik scheme "Runner" di toolbar
   - Pilih "Manage Schemes..."
   - Select "Runner" scheme, klik icon gear → "Duplicate"
  - Rename menjadi "dev"
   - Pastikan checkbox **Shared** aktif
  - Edit "dev" scheme:
     - **Run** tab: Build Configuration → "Debug-dev"
     - **Profile** tab: Build Configuration → "Profile-dev"
     - **Archive** tab: Build Configuration → "Release-dev"

3. **Duplicate Scheme untuk Prod:**
   - Duplicate scheme "Runner" lagi
  - Rename menjadi "prod"
   - Pastikan checkbox **Shared** aktif
  - Edit "prod" scheme:
     - **Run** tab: Build Configuration → "Debug-prod"
     - **Profile** tab: Build Configuration → "Profile-prod"
     - **Archive** tab: Build Configuration → "Release-prod"

4. **Verifikasi Configuration:**
   - Klik project "Runner" di navigator
   - Pilih target "Runner"
   - Tab "Build Settings"
   - Cari "Product Bundle Identifier"
   - Pastikan setiap configuration menggunakan `$(PRODUCT_BUNDLE_IDENTIFIER)` dari xcconfig

5. **Verifikasi Scheme dari Terminal (Opsional tapi direkomendasikan):**
  ```bash
  xcodebuild -list -workspace ios/Runner.xcworkspace
  ```
  Pastikan output menampilkan:
  - `Runner`
  - `dev`
  - `prod`

### 4. Cara Menjalankan Aplikasi

#### Android:

**Debug Mode:**
```bash
# Dev flavor
flutter run --flavor dev -t lib/main_dev.dart

# Prod flavor
flutter run --flavor prod -t lib/main_prod.dart
```

**Release Mode:**
```bash
# Dev flavor
flutter run --release --flavor dev -t lib/main_dev.dart

# Prod flavor
flutter run --release --flavor prod -t lib/main_prod.dart
```

**Build APK:**
```bash
# Dev flavor
flutter build apk --flavor dev -t lib/main_dev.dart

# Prod flavor
flutter build apk --flavor prod -t lib/main_prod.dart
```

**Build App Bundle:**
```bash
# Dev flavor
flutter build appbundle --flavor dev -t lib/main_dev.dart

# Prod flavor
flutter build appbundle --flavor prod -t lib/main_prod.dart
```

#### iOS:

**Debug Mode:**
```bash
# Dev flavor
flutter run --flavor dev -t lib/main_dev.dart

# Prod flavor
flutter run --flavor prod -t lib/main_prod.dart
```

**Release Mode:**
```bash
# Dev flavor
flutter run --release --flavor dev -t lib/main_dev.dart

# Prod flavor
flutter run --release --flavor prod -t lib/main_prod.dart
```

**Build IPA (Archive):**
```bash
# Dev flavor
flutter build ipa --flavor dev -t lib/main_dev.dart

# Prod flavor
flutter build ipa --flavor prod -t lib/main_prod.dart
```

**Atau menggunakan Xcode:**
- Pilih scheme "dev" atau "prod"
- Product → Archive

### 5. VS Code Launch Configuration

Project ini sudah dilengkapi dengan file `.vscode/launch.json` yang berisi 4 konfigurasi:

#### Konfigurasi yang Tersedia:

1. **Debug Dev** - Development environment dengan debug mode
2. **Debug Prod** - Production environment dengan debug mode
3. **Release Dev** - Development environment dengan release mode (optimized)
4. **Release Prod** - Production environment dengan release mode (optimized)

#### Isi File `.vscode/launch.json`:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Debug Dev",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_dev.dart",
      "args": ["--flavor", "dev"]
    },
    {
      "name": "Debug Prod",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_prod.dart",
      "args": ["--flavor", "prod"]
    },
    {
      "name": "Release Dev",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_dev.dart",
      "args": ["--release", "--flavor", "dev"]
    },
    {
      "name": "Release Prod",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_prod.dart",
      "args": ["--release", "--flavor", "prod"]
    }
  ]
}
```

#### Cara Menggunakan di VS Code:

1. **Buka Run & Debug Panel**:
   - Klik icon Run & Debug di sidebar (atau tekan `Ctrl/Cmd + Shift + D`)
   - Atau klik status bar bagian bawah

2. **Pilih Konfigurasi**:
   - Dari dropdown di bagian atas panel, pilih salah satu:
     - "Debug Dev" - untuk development harian
     - "Debug Prod" - untuk testing production config
     - "Release Dev" - untuk testing performa di dev environment
     - "Release Prod" - untuk testing final sebelum release

3. **Jalankan Aplikasi**:
   - Klik tombol play hijau (▶️) atau tekan `F5`
   - Aplikasi akan running dengan konfigurasi yang dipilih

4. **Keyboard Shortcuts**:
   - `F5` - Start debugging dengan konfigurasi terpilih
   - `Ctrl/Cmd + F5` - Run without debugging
   - `Shift + F5` - Stop debugging
   - `Ctrl/Cmd + Shift + F5` - Restart debugging

#### Kapan Menggunakan Masing-masing Konfigurasi:

- **Debug Dev**: 
  - ✅ Development harian
  - ✅ Testing features baru
  - ✅ Hot reload/hot restart bekerja optimal
  - ✅ Logging enabled untuk debugging

- **Debug Prod**: 
  - ✅ Testing dengan production API
  - ✅ Verifikasi behavior di production environment
  - ✅ Testing tanpa logging

- **Release Dev**: 
  - ✅ Testing performa aplikasi
  - ✅ Mengecek optimized build dengan dev config
  - ⚠️ Build time lebih lama (dengan optimizations)

- **Release Prod**: 
  - ✅ Final testing sebelum release
  - ✅ Testing performa production
  - ✅ Simulasi production build
  - ⚠️ No hot reload, build time lebih lama

### 6. Keuntungan Menggunakan Flavor

1. **Isolasi Environment**: Dev dan prod terpisah, aplikasi bisa ter-install bersamaan
2. **Konfigurasi Berbeda**: API endpoint, logging, analytics berbeda per environment
3. **Testing Lebih Mudah**: Test di dev environment tanpa mengubah prod
4. **Deployment Safer**: Tidak akan accidentally deploy dev config ke production
5. **Multiple Testers**: Tim bisa test dev dan prod version secara bersamaan

### 7. Tips & Best Practices

1. **Bundle ID/Application ID Berbeda**: 
   - Dev menggunakan suffix `.dev` agar bisa install bersamaan dengan prod
   
2. **Jangan Hardcode Config**:
   - Selalu ambil config dari `AppConfig.instance`
   - Contoh: `AppConfig.instance.apiBaseUrl` instead of hardcoded URL

3. **Environment Variables**:
   - Untuk sensitive data (API keys), pertimbangkan menggunakan environment variables atau secret management

4. **Icon Berbeda** (Opsional):
   - Buat icon berbeda untuk dev (misal: tambah label "DEV") untuk mudah membedakan

5. **Naming Convention**:
   - Gunakan naming yang konsisten: `main_dev.dart`, `main_prod.dart`
   - Android flavors: lowercase (`dev`, `prod`)
  - iOS schemes: lowercase (`dev`, `prod`)

### Troubleshooting

**Android:**
- Jika error saat build, coba: `flutter clean && flutter pub get`
- Pastikan flavor name di command match dengan yang didefinisikan di `build.gradle.kts`

**iOS:**
- Jika muncul error `The Xcode project does not define custom schemes. You cannot use the --flavor option`, cek:
  1. Scheme `dev` dan `prod` sudah dibuat
  2. Kedua scheme sudah **Shared**
  3. `xcodebuild -list -workspace ios/Runner.xcworkspace` sudah menampilkan scheme custom
- Jika flavor iOS tetap tidak terbaca, jalankan:
  ```bash
  flutter clean
  flutter pub get
  ```
  lalu buka ulang Xcode dan build ulang
- Jika bundle ID error, check `PRODUCT_BUNDLE_IDENTIFIER` di Build Settings
- Jangan gunakan `pod init` pada project Flutter yang sudah ada, karena bisa membuat Podfile generic yang tidak sesuai
