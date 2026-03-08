# Study Jam 3 — Flutter Data Architecture

> **GDG on Campus** · Fetch · Manage · Persist

## 🚀 Cara Menjalankan

```bash
# 1. Install dependencies
flutter pub get

# 2. Jalankan app
flutter run
```

> Tidak perlu menjalankan `build_runner` — project ini menggunakan manual parsing agar langsung bisa dijalankan.

---

## 🧰 Tech Stack

| Layer | Package |
|---|---|
| Networking | `dio` |
| State Management | `flutter_bloc` + `equatable` |
| Local Storage | `shared_preferences` |
| Dependency Injection | `get_it` |
| Env Config | `flutter_dotenv` |

---

## 📁 Struktur Folder

```
lib/
├── core/
│   ├── constants/        ← API URL, Storage keys
│   ├── di/               ← GetIt setup (injection.dart)
│   ├── error/            ← Custom Failure classes
│   ├── network/          ← DioClient + Interceptors
│   ├── services/         ← LocalStorageService
│   └── widgets/          ← AppErrorWidget, ShimmerLoading
└── features/
    └── users/
        ├── data/
        │   ├── datasources/   ← UserRemoteDataSource (Dio)
        │   ├── models/        ← UserModel (JSON parsing)
        │   └── repositories/  ← UserRepositoryImpl (cache + API)
        ├── domain/
        │   ├── entities/      ← User (pure Dart class)
        │   └── repositories/  ← UserRepository (abstract)
        └── presentation/
            ├── bloc/          ← UserCubit + UserState
            ├── pages/         ← SplashPage, UserPage
            └── widgets/       ← UserCard
```

---

## 🔄 Alur Data

```
UserPage
  └─► UserCubit.fetchUsers()
        └─► UserRepository
              ├── [Cache valid] → SharedPreferences
              └── [No cache]   → Dio → GET /users → simpan cache
                    └─► emit(UserLoaded(users))
                          └─► BlocBuilder rebuild UI ✅
```

---

## 📚 Materi Study Jam

Lihat folder `docs/` untuk materi lengkap:

| File | Topik |
|---|---|
| `01_arsitektur_data.md` | Konsep & Big Picture |
| `02_setup_project.md` | Setup & Dependencies |
| `03_fetch_dio.md` | HTTP Request dengan Dio |
| `04_model_freezed.md` | Data Model & JSON Parsing |
| `05_bloc_cubit.md` | State Management |
| `06_shared_preferences.md` | Local Storage |
| `07_dependency_injection.md` | GetIt DI |
| `08_integrasi_lengkap.md` | Full Integration |
| `09_error_handling.md` | Error & Loading UX |
| `10_tips_best_practices.md` | Tips & Checklist |

---

## ✅ Fitur yang Sudah Ada

- [x] Fetch users dari `jsonplaceholder.typicode.com`
- [x] Cache otomatis di SharedPreferences (TTL 10 menit)
- [x] Shimmer loading saat data dimuat
- [x] Error state dengan tombol "Coba Lagi"
- [x] Pull-to-refresh
- [x] Splash screen dengan auth check
- [x] Dependency Injection dengan GetIt
- [x] Auth Interceptor (siap pasang token)
- [x] Log Interceptor (aktif di debug mode)

## 🔧 Langkah Selanjutnya

- [ ] Tambah halaman Login + Auth Cubit
- [ ] Tambah halaman Detail User
- [ ] Migrasi model ke Freezed + json_serializable
- [ ] Tambah unit test untuk Cubit dan Repository
- [ ] Ganti cache ke Hive untuk data lebih kompleks

---

*GDG on Campus — Study Jam Flutter 🚀*
