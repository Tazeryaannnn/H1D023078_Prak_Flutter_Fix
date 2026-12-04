# Pertemuan 5 — Integrasi CRUD Flutter dengan REST API (Bagian 2)

Folder ini berisi seluruh kode dari **Modul 5 Pemrograman Mobile: Operasi CRUD dengan API CodeIgniter 4 (Bagian 2)** (`5_CRUD_Module_Flutter_2_2.pdf`), yang menyatukan UI Flutter dari Pertemuan 4 dengan REST API `toko-api` melalui lapisan **Helpers**, **BLoC**, dan **Common Dialog Widget**.

## Deskripsi Soal / Latihan Modul 5
Pada pertemuan kelima, seluruh fungsionalitas aplikasi **Toko Kita** dihubungkan secara langsung ke REST API CodeIgniter 4:
1. Menambahkan dependensi `http: ^0.13.4` (HTTP request ke REST API) dan `shared_preferences: ^2.0.11` (menyimpan token autentikasi & `userID`).
2. Membuat lapisan **Helpers** (`user_info.dart`, `app_exception.dart`, `api.dart`, `api_url.dart`) untuk manajemen sesi login, penanganan error HTTP, pengiriman request `POST`/`GET`/`DELETE`, dan pemusatan daftar URL endpoint.
3. Membuat lapisan **BLoC** (`registrasi_bloc.dart`, `login_bloc.dart`, `logout_bloc.dart`, `produk_bloc.dart`) sebagai penghubung antara UI dan REST API.
4. Membuat widget dialog reusable (`success_dialog.dart` dan `warning_dialog.dart`).
5. Memodifikasi `main.dart` (auto-redirect berdasarkan status token login) serta seluruh halaman UI (`registrasi_page.dart`, `login_page.dart`, `produk_page.dart` dengan `FutureBuilder`, `produk_form.dart` dengan fungsi `simpan()` & `ubah()`, dan `produk_detail.dart` dengan fungsi hapus).

## Struktur File
```text
pertemuan_5/
├── pubspec.yaml
├── lib/
│   ├── main.dart
│   ├── helpers/
│   │   ├── api.dart
│   │   ├── api_url.dart
│   │   ├── app_exception.dart
│   │   └── user_info.dart
│   ├── bloc/
│   │   ├── login_bloc.dart
│   │   ├── logout_bloc.dart
│   │   ├── produk_bloc.dart
│   │   └── registrasi_bloc.dart
│   ├── model/
│   │   ├── login.dart
│   │   ├── produk.dart
│   │   └── registrasi.dart
│   ├── widget/
│   │   ├── success_dialog.dart
│   │   └── warning_dialog.dart
│   └── ui/
│       ├── login_page.dart
│       ├── produk_detail.dart
│       ├── produk_form.dart
│       ├── produk_page.dart
│       └── registrasi_page.dart
├── screenshots/
│   ├── 01_cek_koneksi_api.png
│   ├── 02_registrasi_sukses.png
│   ├── 03_login_gagal.png
│   ├── 04_list_produk_login.png
│   └── 05_list_produk_api.png
└── README.md
```

## Penjelasan Kode per File

### A. Lapisan Helpers (`lib/helpers/`)
- **`user_info.dart`**: Menyimpan dan membaca `token` (`String`) serta `userID` (`int`) pada `SharedPreferences`, serta metode `logout()` untuk membersihkan sesi (`pref.clear()`).
- **`app_exception.dart`**: Kelas kustom `AppException` beserta turunannya (`FetchDataException`, `BadRequestException`, `UnauthorisedException`, `UnprocessableEntityException`, `InvalidInputException`) untuk memetakan kode error HTTP menjadi pesan yang jelas.
- **`api.dart`**: Menyediakan metode `post`, `get`, dan `delete` yang otomatis menyertakan header `Authorization: Bearer <token>`, menangani `SocketException` (tidak ada koneksi internet), serta memeriksa `response.statusCode` via `_returnResponse`. *(Catatan perbaikan: `Uri.parse(url)` diterapkan pada `get` dan `delete` agar kompatibel dengan `http ^0.13.4`.)*
- **`api_url.dart`**: Menyimpan `baseUrl` (`http://10.0.2.2/toko-api/public` untuk Android Emulator) dan seluruh endpoint (`registrasi`, `login`, `listProduk`, `createProduk`, `updateProduk(id)`, `showProduk(id)`, `deleteProduk(id)`).

### B. Lapisan BLoC (`lib/bloc/`)
- **`registrasi_bloc.dart`**: Mengirimkan `nama`, `email`, dan `password` ke `ApiUrl.registrasi` lalu mengembalikan objek `Registrasi.fromJson`.
- **`login_bloc.dart`**: Mengirimkan `email` dan `password` ke `ApiUrl.login` lalu mengembalikan objek `Login.fromJson`.
- **`logout_bloc.dart`**: Memanggil `UserInfo().logout()` untuk menghapus token dan `userID`.
- **`produk_bloc.dart`**: Mengelola 4 aksi API produk: `getProduks()` (GET list), `addProduk()` (POST create), `updateProduk()` (POST update), dan `deleteProduk()` (DELETE by ID).

### C. Common Dialog Widgets (`lib/widget/`)
- **`success_dialog.dart`**: Dialog pop-up kustom bertajuk **SUKSES** (hijau) dengan deskripsi pesan dan callback `okClick`.
- **`warning_dialog.dart`**: Dialog pop-up kustom bertajuk **GAGAL** (merah) untuk menampilkan pesan kesalahan saat proses API gagal.

### D. Integrasi pada `main.dart` & Halaman UI (`lib/ui/`)
- **`main.dart`**: Diubah menjadi `StatefulWidget` yang memanggil `isLogin()` di `initState()`. Jika `UserInfo().getToken()` tidak `null`, langsung membuka `ProdukPage()`, jika `null` membuka `LoginPage()`.
- **`registrasi_page.dart`**: Menambahkan fungsi `_submit()` yang memanggil `RegistrasiBloc.registrasi(...)`, menampilkan `SuccessDialog` jika berhasil atau `WarningDialog` jika gagal.
- **`login_page.dart`**: Menambahkan fungsi `_submit()` yang memanggil `LoginBloc.login(...)`, menyimpan `token` & `userID` ke `UserInfo`, lalu mengarahkan ke `ProdukPage` dengan `Navigator.pushReplacement`.
- **`produk_page.dart`**: Mengaktifkan aksi `LogoutBloc.logout()` pada `Drawer`, serta mengganti daftar statis menjadi `FutureBuilder<List>` yang memanggil `ProdukBloc.getProduks()` dan menampilkannya lewat widget `ListProduk` (`ListView.builder`).
- **`produk_form.dart`**: Menambahkan fungsi `simpan()` (`ProdukBloc.addProduk`) dan `ubah()` (`ProdukBloc.updateProduk`), dipanggil secara kondisional di `_buttonSubmit()` berdasarkan apakah `widget.produk != null`.
- **`produk_detail.dart`**: Mengaktifkan fungsi hapus pada tombol `"Ya"` di `confirmHapus()` dengan memanggil `ProdukBloc.deleteProduk(id: widget.produk!.id)` lalu kembali ke `ProdukPage`. *(Catatan perbaikan: pada modul PDF halaman 35–36 terdapat salah salin yang mengarah ke `ProdukForm`; di file ini sudah diperbaiki agar benar-benar memanggil `ProdukBloc.deleteProduk`.)*

## Screenshot Hasil

### 1. Uji Koneksi Base URL API di Emulator
![Cek Koneksi API](screenshots/01_cek_koneksi_api.png)

### 2. Registrasi Berhasil (`SuccessDialog`)
![Registrasi Sukses](screenshots/02_registrasi_sukses.png)

### 3. Login Gagal (`WarningDialog`)
![Login Gagal](screenshots/03_login_gagal.png)

### 4. Halaman List Produk Setelah Login Berhasil
![List Produk Login](screenshots/04_list_produk_login.png)

### 5. Halaman List Produk dari REST API (`FutureBuilder`)
![List Produk dari API](screenshots/05_list_produk_api.png)

## Cara Menjalankan
1. Pastikan XAMPP (Apache & MySQL) aktif dan backend `toko-api` dari `pertemuan_4/toko-api` sudah berada di `C:\xampp\htdocs\toko-api`.
2. Jalankan `flutter create tokokita`, lalu salin `pubspec.yaml` dan folder `lib/` dari direktori ini.
3. Jalankan `flutter pub get`, kemudian `flutter run` pada Android Emulator.
