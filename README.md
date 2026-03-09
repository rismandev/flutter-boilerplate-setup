# flutter_boilerplate_setup

A Flutter boilerplate project with Clean Architecture structure.

## Branch: 01-initial-setup

### Perubahan pada Branch Ini

#### 1. Konfigurasi Platform
- **Platform yang Didukung**: Android dan iOS saja
- **File yang Dimodifikasi**: `pubspec.yaml`
- **Folder yang Dihapus**: `linux/`, `macos/`, `web/`, `windows/`
- **Alasan**: Fokus development pada platform mobile (Android & iOS)

#### 2. Struktur Folder Clean Architecture

Implementasi Clean Architecture untuk memisahkan concerns dan meningkatkan maintainability code.

```
lib/
├── core/                   # Shared resources across the app
│   ├── constants/          # App-wide constants (API keys, URLs, etc)
│   ├── errors/             # Custom error classes & exceptions
│   ├── network/            # Network utilities (HTTP client, interceptors)
│   ├── themes/             # Theme data & styling
│   ├── utils/              # Helper functions & utilities
│   └── widgets/            # Reusable widgets across features
├── features/               # Feature modules (organized by feature)
│   └── [feature_name]/     # Each feature follows this structure:
│       ├── data/           # Data layer
│       │   ├── datasources/    # Remote & Local data sources
│       │   ├── models/         # Data models (JSON serialization)
│       │   └── repositories/   # Repository implementations
│       ├── domain/         # Business logic layer
│       │   ├── entities/       # Business objects
│       │   ├── repositories/   # Repository interfaces
│       │   └── usecases/       # Business use cases
│       └── presentation/   # UI layer
│           ├── bloc/           # State management (BLoC/Cubit)
│           ├── pages/          # Screen/Page widgets
│           └── widgets/        # Feature-specific widgets
└── main.dart              # App entry point
```

### Penjelasan Layer Clean Architecture

#### Core Layer
Layer ini berisi resource yang dapat digunakan di seluruh aplikasi:

- **constants/**: Menyimpan konstanta aplikasi seperti API endpoints, configuration values, app strings, dll.
- **errors/**: Berisi custom exception classes dan error handling utilities.
- **network/**: Konfigurasi HTTP client, interceptors, dan network-related utilities.
- **themes/**: App theme, colors, text styles, dan styling configuration.
- **utils/**: Helper functions, extensions, dan utility classes yang bersifat umum.
- **widgets/**: Reusable widgets yang dapat digunakan di berbagai fitur.

#### Features Layer
Setiap fitur diorganisir dalam folder terpisah dengan struktur 3-layer:

1. **Data Layer** (`data/`)
   - `datasources/`: Implementasi pengambilan data dari API (remote) atau database lokal (local)
   - `models/`: Data models dengan JSON serialization/deserialization
   - `repositories/`: Implementasi repository yang menghubungkan data sources dengan domain layer

2. **Domain Layer** (`domain/`)
   - `entities/`: Pure Dart objects yang merepresentasikan business objects
   - `repositories/`: Abstract class/interface untuk repository
   - `usecases/`: Business logic dan use cases aplikasi

3. **Presentation Layer** (`presentation/`)
   - `bloc/` atau `cubit/`: State management (BLoC pattern)
   - `pages/`: Screen/page widgets
   - `widgets/`: Widgets yang spesifik untuk fitur ini

### Keuntungan Clean Architecture

1. **Separation of Concerns**: Setiap layer memiliki tanggung jawab yang jelas
2. **Testability**: Mudah untuk membuat unit test karena dependency injection
3. **Maintainability**: Code lebih mudah di-maintain dan di-update
4. **Scalability**: Struktur yang jelas memudahkan penambahan fitur baru
5. **Independence**: Business logic tidak bergantung pada framework atau UI

### Cara Menambahkan Fitur Baru

Contoh untuk membuat fitur "authentication":

```bash
lib/features/authentication/
├── data/
│   ├── datasources/
│   │   ├── auth_remote_datasource.dart
│   │   └── auth_local_datasource.dart
│   ├── models/
│   │   └── user_model.dart
│   └── repositories/
│       └── auth_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── user.dart
│   ├── repositories/
│   │   └── auth_repository.dart
│   └── usecases/
│       ├── login.dart
│       └── logout.dart
└── presentation/
    ├── bloc/
    │   ├── auth_bloc.dart
    │   ├── auth_event.dart
    │   └── auth_state.dart
    ├── pages/
    │   └── login_page.dart
    └── widgets/
        └── login_form.dart
```

### Next Steps

Pada branch selanjutnya akan ditambahkan:
- State management (BLoC/Riverpod/Provider)
- Dependency injection (get_it)
- Routing & navigation
- API integration
- Local storage (Hive/SharedPreferences)
- Testing setup
