# Pertemuan 4 — Operasi CRUD dengan API CodeIgniter 4 (Bagian 1)

Folder ini berisi seluruh kode dari **Modul 4 Pemrograman Mobile: Operasi CRUD dengan API CodeIgniter 4 (Bagian 1)** (`4_CRUD_Module_Flutter_bagian_1_2.pdf`), mencakup sisi backend **RESTful API CodeIgniter 4 (`toko-api`)** dan sisi frontend **Flutter (`tokokita`)** tahap model serta antarmuka UI.

## Deskripsi Soal / Latihan Modul 4
Pada pertemuan keempat, mahasiswa membangun fondasi aplikasi *client-server* **Toko Kita** dalam dua tahap utama:
1. **Backend RESTful API (`toko-api`)**:
   - Membuat database MySQL `toko_api` dengan 3 tabel: `member`, `member_token`, dan `produk`.
   - Mengonfigurasi CodeIgniter 4 (`app/Config/Database.php` dan `app/Config/Routes.php`).
   - Membuat `RestfulController` sebagai format respons JSON standar (`code`, `status`, `data`).
   - Membuat Model & Controller untuk **Registrasi**, **Login** (dengan hashing password & generator token acak), serta **CRUD Produk** (`create`, `list`, `detail`, `ubah`, `hapus`).
   - Menguji seluruh endpoint menggunakan **Postman**.
2. **Frontend Flutter (`tokokita` - Bagian 1)**:
   - Membuat kelas **Model** (`Login`, `Registrasi`, `Produk`) beserta factory `fromJson` untuk parsing JSON.
   - Membangun halaman UI dengan validasi form: `RegistrasiPage`, `LoginPage`, `ProdukForm` (mode Tambah & Ubah), `ProdukDetail` (dengan tombol Edit & Delete), dan `ProdukPage` (daftar produk statis sementara sebelum diintegrasikan ke API di Pertemuan 5).

## Struktur File
```text
pertemuan_4/
├── toko-api/                              # Backend CodeIgniter 4
│   ├── database/toko_api.sql
│   └── app/
│       ├── Config/
│       │   ├── Database.php
│       │   └── Routes.php
│       ├── Controllers/
│       │   ├── RestfulController.php
│       │   ├── RegistrasiController.php
│       │   ├── LoginController.php
│       │   └── ProdukController.php
│       └── Models/
│           ├── MRegistrasi.php
│           ├── MMember.php
│           ├── MLogin.php
│           └── MProduk.php
├── tokokita/                              # Frontend Flutter (Bagian 1)
│   ├── pubspec.yaml
│   └── lib/
│       ├── main.dart
│       ├── model/
│       │   ├── login.dart
│       │   ├── registrasi.dart
│       │   └── produk.dart
│       └── ui/
│           ├── registrasi_page.dart
│           ├── login_page.dart
│           ├── produk_form.dart
│           ├── produk_detail.dart
│           └── produk_page.dart
├── screenshots/
│   ├── 01_postman_registrasi.png
│   ├── 02_postman_login.png
│   ├── 03_postman_create_produk.png
│   ├── 04_postman_list_produk.png
│   ├── 05_postman_show_produk.png
│   ├── 06_postman_update_produk.png
│   ├── 07_postman_delete_produk.png
│   ├── 08_ui_registrasi.png
│   ├── 09_ui_login.png
│   ├── 10_ui_list_produk.png
│   ├── 11_ui_tambah_produk.png
│   ├── 12_ui_detail_produk.png
│   └── 13_ui_ubah_produk.png
└── README.md
```

## Penjelasan Kode per File

### A. Backend CodeIgniter 4 (`toko-api/`)
- **`database/toko_api.sql`**: Skema DDL untuk membuat database `toko_api` beserta tabel `member`, `member_token` (dengan foreign key ke `member.id`), dan `produk`.
- **`app/Config/Database.php`**: Konfigurasi koneksi MySQL (`hostname: localhost`, `username: root`, `database: toko_api`).
- **`app/Config/Routes.php`**: Mendefinisikan endpoint `/registrasi` (POST), `/login` (POST), dan grup `/produk` (POST, GET, GET `/{id}`, PUT `/{id}`, POST `/{id}/update`, DELETE `/{id}`).
- **`app/Controllers/RestfulController.php`**: Kelas induk controller API yang mengatur `$format = 'json'` dan menyediakan metode `responseHasil($code, $status, $data)`.
- **`RegistrasiController.php` & `MRegistrasi.php`**: Menerima `nama`, `email`, `password`, mengenkripsi password dengan `password_hash(..., PASSWORD_DEFAULT)`, lalu menyimpannya ke tabel `member`.
- **`LoginController.php`, `MMember.php`, & `MLogin.php`**: Memverifikasi email dan password (`password_verify`), membuat token acak 100 karakter (`RandomString`), menyimpan token ke tabel `member_token`, dan mengembalikan token beserta info user.
- **`ProdukController.php` & `MProduk.php`**: Menyediakan 5 operasi CRUD (`create`, `list`, `detail`, `ubah`, `hapus`) terhadap tabel `produk`.

### B. Frontend Flutter (`tokokita/`)
- **`lib/model/login.dart`, `registrasi.dart`, `produk.dart`**: Kelas model Dart yang memetakan respons JSON dari REST API ke objek Dart melalui factory constructor `fromJson(Map<String, dynamic> obj)`.
- **`lib/ui/registrasi_page.dart`**: Form registrasi dengan `GlobalKey<FormState>` dan validasi input (nama minimal 3 karakter, format email dengan `RegExp`, password minimal 6 karakter, serta kecocokan konfirmasi password).
- **`lib/ui/login_page.dart`**: Form login (email & password) dengan validasi wajib isi serta tautan `InkWell` untuk berpindah ke `RegistrasiPage`.
- **`lib/ui/produk_form.dart`**: Form serbaguna yang mendeteksi apakah properti `widget.produk` bernilai `null` (mode **TAMBAH PRODUK**) atau berisi objek (mode **UBAH PRODUK**, mengisi otomatis semua `TextEditingController`).
- **`lib/ui/produk_detail.dart`**: Menampilkan detail kode, nama, dan harga produk beserta tombol `EDIT` (membuka `ProdukForm` dengan data produk) dan `DELETE` (memunculkan `AlertDialog` konfirmasi).
- **`lib/ui/produk_page.dart`**: Menampilkan daftar produk menggunakan `ListView` dan widget `ItemProduk` (`Card` + `ListTile`), tombol `+` di `AppBar` untuk tambah produk, serta `Drawer` berisi menu `Logout`.

## Screenshot Hasil

### Pengujian REST API dengan Postman
1. **POST `/registrasi`**
   ![Postman Registrasi](screenshots/01_postman_registrasi.png)
2. **POST `/login`**
   ![Postman Login](screenshots/02_postman_login.png)
3. **POST `/produk` (Create Produk)**
   ![Postman Create Produk](screenshots/03_postman_create_produk.png)
4. **GET `/produk` (List Produk)**
   ![Postman List Produk](screenshots/04_postman_list_produk.png)
5. **GET `/produk/{id}` (Show Produk)**
   ![Postman Show Produk](screenshots/05_postman_show_produk.png)
6. **PUT `/produk/{id}` (Update Produk)**
   ![Postman Update Produk](screenshots/06_postman_update_produk.png)
7. **DELETE `/produk/{id}` (Delete Produk)**
   ![Postman Delete Produk](screenshots/07_postman_delete_produk.png)

### Tampilan Antarmuka Flutter (`tokokita`)
8. **Halaman Registrasi**
   ![UI Registrasi](screenshots/08_ui_registrasi.png)
9. **Halaman Login**
   ![UI Login](screenshots/09_ui_login.png)
10. **Halaman List Produk**
    ![UI List Produk](screenshots/10_ui_list_produk.png)
11. **Halaman Tambah Produk**
    ![UI Tambah Produk](screenshots/11_ui_tambah_produk.png)
12. **Halaman Detail Produk**
    ![UI Detail Produk](screenshots/12_ui_detail_produk.png)
13. **Halaman Ubah Produk**
    ![UI Ubah Produk](screenshots/13_ui_ubah_produk.png)
