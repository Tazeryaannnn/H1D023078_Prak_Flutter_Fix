# Pertemuan 3 — Routes, Side Menu, Login dan Local Storage

Folder ini berisi seluruh kode dari **Modul 3 Pemrograman Mobile: Routes, Side Menu, Login dan Local Storage** (`3_Flutter_Routes_Login_LocalStorage_2.pdf`).

## Deskripsi Soal / Latihan Modul 3
Pada pertemuan ketiga, mahasiswa membangun sistem autentikasi sederhana dan navigasi antar-halaman menggunakan **Drawer (Side Menu)** serta penyimpanan lokal (*Local Storage*) memakai package `shared_preferences`:
1. Menambahkan dependensi `shared_preferences: ^2.0.17` pada `pubspec.yaml`.
2. Membuat halaman **Login** (`login_page.dart`) dengan simulasi validasi kredensial (`username: admin`, `password: admin`), menyimpan `username` ke `SharedPreferences`, dan menampilkan `AlertDialog` untuk status berhasil/gagal.
3. Membuat halaman **Home** (`home_page.dart`) yang membaca kembali `username` tersimpan dari `SharedPreferences` dan menampilkannya pada layar (`Ini adalah halaman User admin`).
4. Membuat komponen **Side Menu** (`sidemenu.dart`) berbasis `Drawer` dengan item menu `Home` dan `About` untuk navigasi menggunakan `Navigator.push`.
5. Membuat halaman **About** (`about_page.dart`) yang juga terhubung ke `Sidemenu`.

## Struktur File
```text
pertemuan_3/
├── pubspec.yaml
├── lib/
│   ├── main.dart
│   ├── login_page.dart
│   ├── home_page.dart
│   ├── sidemenu.dart
│   └── about_page.dart
├── screenshots/
│   ├── 01_login_page.png
│   ├── 02_home_page.png
│   └── 03_sidemenu_drawer.png
└── README.md
```

## Penjelasan Kode per File

### 1. `pubspec.yaml`
Menambahkan package `shared_preferences: ^2.0.17` pada bagian `dependencies` agar aplikasi dapat menyimpan pasangan *key-value* (seperti `username`) secara persisten di penyimpanan lokal perangkat.

### 2. `lib/main.dart`
Mengarahkan halaman awal (`home`) aplikasi `MaterialApp` dengan judul `'Flutter Menu'` langsung ke `LoginPage()`.

### 3. `lib/login_page.dart`
- `_usernameController` & `_passwordController`: Menangkap teks input dari form login.
- `_saveUsername()`: Fungsi `async` untuk memanggil `SharedPreferences.getInstance()` lalu menyimpan nilai username ke kunci `'username'`.
- `_showInput(namacontroller, placeholder, isPassword)`: Helper widget yang menghasilkan `TextField` dengan opsi `obscureText: isPassword` (menyembunyikan karakter untuk kolom password).
- `_showDialog(pesan, alamat)`: Menampilkan `AlertDialog` berisi pesan status dan tombol `'OK'` yang menavigasikan pengguna ke halaman tujuan (`HomePage` jika valid, atau kembali ke `LoginPage` jika salah).
- Validasi tombol `Login` memeriksa apakah username dan password bernilai `'admin'`.

### 4. `lib/home_page.dart`
- `_loadUsername()`: Mengambil nilai `'username'` dari `SharedPreferences` secara asinkron lalu memanggil `setState(() {})` agar UI diperbarui.
- Menampilkan teks `'Ini adalah halaman User $namauser'` di tengah layar serta menyertakan `drawer: const Sidemenu()`.

### 5. `lib/sidemenu.dart`
Widget `Drawer` berisi `ListView` dengan:
- `DrawerHeader` bertuliskan `'Sidemenu'`.
- `ListTile` **Home** (`Icons.home`) yang mengarahkan ke `HomePage()`.
- `ListTile` **About** (`Icons.info`) yang mengarahkan ke `AboutPage()`.

### 6. `lib/about_page.dart`
Halaman statis `StatelessWidget` dengan `AppBar` `'About Page'`, teks tengah `'Ini adalah halaman About'`, dan `drawer: const Sidemenu()`.

## Screenshot Hasil

### 1. Halaman Login
![Halaman Login](screenshots/01_login_page.png)

### 2. Halaman Home (Menampilkan Username dari Local Storage)
![Home Page](screenshots/02_home_page.png)

### 3. Navigasi Side Menu (Drawer)
![Side Menu Drawer](screenshots/03_sidemenu_drawer.png)

## Cara Menjalankan
1. Jalankan `flutter create router_flutter`, lalu salin `pubspec.yaml` dan folder `lib/` dari direktori ini.
2. Jalankan `flutter pub get`.
3. Jalankan `flutter run`, lalu login menggunakan username `admin` dan password `admin`.
