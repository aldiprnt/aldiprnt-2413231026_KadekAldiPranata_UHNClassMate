# UHN ClassMate

UHN ClassMate adalah aplikasi jadwal kelas berbasis Flutter yang dibuat untuk membantu proses pengelolaan dan pengecekan jadwal perkuliahan. Aplikasi ini memiliki dua jenis pengguna, yaitu Admin dan User. Admin dapat menambah, mengubah, menghapus, dan melihat detail jadwal kelas, sedangkan User dapat melihat daftar dan detail jadwal kelas.

Proyek ini menggunakan penyimpanan lokal SQLite melalui package `sqflite`, sehingga data jadwal tetap tersimpan di perangkat setelah aplikasi ditutup.

## Daftar Isi

- [Tentang Aplikasi](#tentang-aplikasi)
- [Fitur Utama](#fitur-utama)
- [Akun Demo](#akun-demo)
- [Teknologi yang Digunakan](#teknologi-yang-digunakan)
- [Struktur Folder](#struktur-folder)
- [Model Data](#model-data)
- [Alur Aplikasi](#alur-aplikasi)
- [Instalasi dan Menjalankan Proyek](#instalasi-dan-menjalankan-proyek)
- [Perintah Build](#perintah-build)
- [Testing](#testing)
- [Database Lokal](#database-lokal)
- [Catatan Upload ke GitHub](#catatan-upload-ke-github)
- [Pengembangan Selanjutnya](#pengembangan-selanjutnya)

## Tentang Aplikasi

UHN ClassMate dirancang sebagai aplikasi sederhana untuk manajemen jadwal kelas. Aplikasi ini cocok digunakan sebagai proyek pembelajaran Flutter, khususnya untuk menerapkan:

- konsep Object Oriented Programming,
- pemisahan kode berdasarkan model, screen, dan service,
- navigasi antar halaman,
- validasi form,
- role-based access sederhana,
- operasi CRUD,
- penyimpanan data lokal dengan SQLite.

Informasi aplikasi yang ditampilkan pada halaman Info:

- Nama aplikasi: UHN ClassMate
- Nama mahasiswa: Kadek Aldi Pranata
- NIM: 2413231026
- Mata kuliah: Object Oriented Programming

## Fitur Utama

### Fitur Umum

- Login menggunakan akun demo.
- Navigasi dashboard berdasarkan role pengguna.
- Melihat daftar jadwal kelas.
- Melihat detail jadwal kelas.
- Halaman informasi aplikasi.
- Logout dari aplikasi.
- Tampilan menggunakan Material Design 3.

### Fitur Admin

Admin memiliki akses penuh untuk mengelola data jadwal:

- melihat daftar jadwal,
- melihat detail jadwal,
- menambah jadwal baru,
- mengubah jadwal yang sudah ada,
- menghapus jadwal dengan dialog konfirmasi.

### Fitur User

User memiliki akses baca untuk jadwal:

- melihat daftar jadwal,
- melihat detail jadwal,
- melihat informasi aplikasi.

User tidak dapat menambah, mengubah, atau menghapus data jadwal.

## Akun Demo

Gunakan akun berikut untuk mencoba aplikasi:

| Role | Username | Password |
| --- | --- | --- |
| Admin | `admin` | `admin123` |
| User | `user` | `user123` |

Login akan diarahkan otomatis ke dashboard sesuai role.

## Teknologi yang Digunakan

| Teknologi | Keterangan |
| --- | --- |
| Flutter | Framework utama untuk membangun aplikasi multi-platform |
| Dart | Bahasa pemrograman yang digunakan Flutter |
| Material 3 | Sistem desain UI aplikasi |
| sqflite | Package untuk database SQLite lokal |
| path | Package untuk mengelola path database |
| flutter_lints | Aturan linting untuk menjaga kualitas kode |

Versi penting dari `pubspec.yaml`:

```yaml
environment:
  sdk: ^3.11.4

dependencies:
  sqflite: ^2.4.2+1
  path: ^1.9.1
```

## Struktur Folder

Struktur utama proyek:

```text
uhn_classmate/
├── android/                 # Konfigurasi platform Android
├── ios/                     # Konfigurasi platform iOS
├── lib/                     # Source code utama aplikasi
│   ├── main.dart            # Entry point aplikasi
│   ├── models/              # Class model data dan user
│   │   ├── admin.dart
│   │   ├── jadwal.dart
│   │   ├── pengguna.dart
│   │   └── user.dart
│   ├── screens/             # Halaman UI aplikasi
│   │   ├── admin_dashboard_screen.dart
│   │   ├── info_app_screen.dart
│   │   ├── jadwal_detail_screen.dart
│   │   ├── jadwal_form_screen.dart
│   │   ├── login_screen.dart
│   │   └── user_dashboard_screen.dart
│   └── services/            # Logic database dan pengelolaan data
│       └── jadwal_service.dart
├── linux/                   # Konfigurasi platform Linux
├── macos/                   # Konfigurasi platform macOS
├── test/                    # File testing
├── web/                     # Konfigurasi platform Web
├── windows/                 # Konfigurasi platform Windows
├── analysis_options.yaml    # Konfigurasi linting Dart
├── pubspec.yaml             # Konfigurasi dependency dan metadata proyek
└── README.md                # Dokumentasi proyek
```

## Model Data

### Pengguna

`Pengguna` adalah class dasar untuk user aplikasi. Class ini menyimpan:

- `username`
- `password`
- `nama`
- `role`

Class ini juga memiliki method `aksesMenu()` yang dapat dioverride oleh role turunan.

### Admin

`Admin` merupakan turunan dari `Pengguna` dengan role `Admin`. Admin memiliki akses menu:

```text
Mengelola jadwal kelas
```

### User

`User` merupakan turunan dari `Pengguna` dengan role `User`. User memiliki akses menu:

```text
Melihat jadwal kelas
```

### Jadwal

`Jadwal` adalah model utama untuk data jadwal perkuliahan. Field yang digunakan:

| Field | Keterangan |
| --- | --- |
| `id` | ID jadwal, dibuat otomatis oleh SQLite |
| `mataKuliah` | Nama mata kuliah |
| `dosen` | Nama dosen pengampu |
| `hari` | Hari perkuliahan |
| `jamMulai` | Jam mulai kelas |
| `jamSelesai` | Jam selesai kelas |
| `ruangan` | Ruangan kelas |
| `kelas` | Nama kelas |
| `semester` | Semester |

Model `Jadwal` memiliki method:

- `toMap()` untuk mengubah object menjadi data map sebelum disimpan ke database,
- `fromMap()` untuk mengubah data dari database menjadi object `Jadwal`,
- getter `jam` untuk menampilkan format jam mulai sampai jam selesai.

## Alur Aplikasi

1. Aplikasi dimulai dari `main.dart`.
2. `UhnClassMateApp` membuat instance `JadwalService`.
3. Halaman awal yang ditampilkan adalah `LoginScreen`.
4. Pengguna login menggunakan akun demo.
5. Jika login sebagai Admin, aplikasi membuka `AdminDashboardScreen`.
6. Jika login sebagai User, aplikasi membuka `UserDashboardScreen`.
7. Data jadwal dibaca dari database lokal melalui `JadwalService`.
8. Admin dapat melakukan tambah, edit, dan hapus jadwal.
9. User hanya dapat melihat daftar dan detail jadwal.
10. Pengguna dapat membuka halaman Info atau logout dari aplikasi.

## Instalasi dan Menjalankan Proyek

### 1. Prasyarat

Pastikan sudah menginstal:

- Flutter SDK,
- Dart SDK,
- Android Studio atau Visual Studio Code,
- emulator Android atau perangkat fisik,
- Git.

Cek instalasi Flutter:

```bash
flutter doctor
```

Pastikan tidak ada error penting pada hasil `flutter doctor`.

### 2. Clone Repository

Jika proyek sudah diupload ke GitHub, clone dengan perintah:

```bash
git clone https://github.com/username/uhn_classmate.git
cd uhn_classmate
```

Ganti `username` dengan username GitHub pemilik repository.

### 3. Install Dependency

Jalankan:

```bash
flutter pub get
```

### 4. Jalankan Aplikasi

Untuk menjalankan aplikasi:

```bash
flutter run
```

Jika ingin memilih device tertentu:

```bash
flutter devices
flutter run -d <device_id>
```

Contoh menjalankan di Chrome:

```bash
flutter run -d chrome
```

Contoh menjalankan di Android emulator:

```bash
flutter run -d emulator-5554
```

## Perintah Build

### Build APK Android

```bash
flutter build apk
```

Hasil build biasanya berada di:

```text
build/app/outputs/flutter-apk/app-release.apk
```

### Build App Bundle Android

```bash
flutter build appbundle
```

Hasil build biasanya berada di:

```text
build/app/outputs/bundle/release/app-release.aab
```

### Build Web

```bash
flutter build web
```

Hasil build berada di:

```text
build/web/
```

### Build Windows

```bash
flutter build windows
```

Hasil build berada di:

```text
build/windows/x64/runner/Release/
```

## Testing

Untuk menjalankan test:

```bash
flutter test
```

Untuk melakukan analisis kode:

```bash
flutter analyze
```

Perintah ini berguna untuk mengecek error, warning, dan aturan lint yang digunakan proyek.

## Database Lokal

Aplikasi menggunakan SQLite lokal dengan nama database:

```text
uhn_classmate.db
```

Tabel utama:

```text
jadwal
```

Kolom tabel `jadwal`:

| Kolom Database | Keterangan |
| --- | --- |
| `id` | Primary key auto increment |
| `mata_kuliah` | Nama mata kuliah |
| `dosen` | Nama dosen |
| `hari` | Hari kuliah |
| `jam_mulai` | Jam mulai |
| `jam_selesai` | Jam selesai |
| `ruangan` | Ruangan |
| `kelas` | Kelas |
| `semester` | Semester |

Saat database pertama kali dibuat dan tabel masih kosong, aplikasi otomatis mengisi beberapa data awal:

| Mata Kuliah | Hari | Jam | Ruangan |
| --- | --- | --- | --- |
| Object Oriented Programming | Senin | 08.00 - 09.40 | Lab Komputer |
| Basis Data | Selasa | 10.00 - 11.40 | Ruang 201 |
| Struktur Data | Rabu | 13.00 - 14.40 | Ruang 202 |
| Pemrograman Mobile | Kamis | 08.00 - 09.40 | Lab Mobile |
| Kecerdasan Buatan | Jumat | 10.00 - 11.40 | Ruang 203 |

Operasi database dikelola di:

```text
lib/services/jadwal_service.dart
```

Method utama:

- `getJadwal()` untuk mengambil daftar jadwal,
- `tambahJadwal()` untuk menambah data jadwal,
- `ubahJadwal()` untuk memperbarui data jadwal,
- `hapusJadwal()` untuk menghapus data jadwal.

## Catatan Upload ke GitHub

Sebelum upload ke GitHub, pastikan file build dan cache tidak ikut terupload. Flutter biasanya sudah menyediakan `.gitignore`, tetapi tetap cek agar folder berikut tidak masuk repository:

```text
.dart_tool/
build/
.idea/
```

Langkah upload ke GitHub dari folder proyek:

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/username/uhn_classmate.git
git push -u origin main
```

Ganti URL remote dengan URL repository GitHub yang dibuat.

Jika folder `build/` sudah terlanjur masuk staging, hapus dari tracking Git dengan:

```bash
git rm -r --cached build
git commit -m "Remove build folder from repository"
```

## Pengembangan Selanjutnya

Beberapa ide pengembangan untuk versi berikutnya:

- Menambahkan register user.
- Menyimpan akun pengguna ke database.
- Menambahkan pencarian jadwal berdasarkan mata kuliah, dosen, atau hari.
- Menambahkan filter berdasarkan kelas dan semester.
- Menambahkan validasi format jam.
- Menambahkan fitur dark mode.
- Menambahkan halaman profil pengguna.
- Menambahkan export jadwal ke PDF.
- Menambahkan sinkronisasi data ke backend atau cloud database.

## Lisensi

Proyek ini dibuat untuk kebutuhan pembelajaran dan pengembangan aplikasi Flutter.
