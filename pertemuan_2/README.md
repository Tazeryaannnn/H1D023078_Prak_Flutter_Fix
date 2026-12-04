# Pertemuan 2 — Pengenalan dan Desain Framework Flutter

Folder ini berisi seluruh kode latihan dari **Modul 2 Pemrograman Mobile: Pengenalan dan Desain Framework Flutter** (`2_Pemrograman_Mobile_Flutter_Widget_and_Design_rev_2.pdf`).

## Deskripsi Soal / Latihan Modul 2
Pada pertemuan kedua, mahasiswa mempelajari dasar pengembangan antarmuka (UI) menggunakan Flutter dan bahasa Dart dengan fokus pada:
1. Memahami perbedaan **StatelessWidget** (tampilan statis tanpa perubahan state internal) dan **StatefulWidget** (tampilan dinamis yang dapat merender ulang ketika state/input berubah).
2. Memisahkan kode halaman ke beberapa file `.dart` terpisah agar mudah dibaca dan dipelihara (*modularisasi*).
3. Membuat layout dasar menggunakan **Hello World (`Center` & `Text`)**, **Column** (susunan vertikal), dan **Row** (susunan horizontal).
4. Membuat **Form Produk** (`ProdukForm`) menggunakan `TextField` dan `TextEditingController`, lalu mengirimkan data input ke halaman **Detail Produk** (`ProdukDetail`) melalui `Navigator.of(context).push`.
5. Menampilkan daftar item produk dalam bentuk kartu menggunakan **ListView**, **Card**, dan **ListTile** (`ProdukPage`).

## Struktur File
```text
pertemuan_2/
├── pubspec.yaml
├── lib/
│   ├── main.dart
│   ├── hello_world.dart
│   ├── column_widget.dart
│   ├── row_widget.dart
│   └── ui/
│       ├── produk_form.dart
│       ├── produk_detail.dart
│       └── produk_page.dart
├── screenshots/
│   ├── 01_flutter_demo_home.png
│   ├── 02_hello_world.png
│   ├── 03_column_widget.png
│   └── 04_listview_produk.png
└── README.md
```

## Penjelasan Kode per File

### 1. `lib/main.dart`
Titik masuk (*entry point*) aplikasi Flutter. Fungsi `main()` memanggil `runApp(const MyApp())`. Widget `MyApp` bertipe `StatelessWidget` dan mengembalikan `MaterialApp` yang membungkus seluruh aplikasi dengan tema Material Design. Properti `home` dapat diubah untuk menjalankan salah satu latihan (`HelloWorld`, `ColumnWidget`, `RowWidget`, `ProdukForm`, atau `ProdukPage`).

### 2. `lib/hello_world.dart`
Menampilkan halaman dasar menggunakan `Scaffold`:
- `AppBar` menampilkan bilah judul `'Belajar Flutter'`.
- `Center` memposisikan `child` tepat di tengah layar.
- `Text('Hello World')` menampilkan teks statis.

### 3. `lib/column_widget.dart`
Menggunakan widget `Column` dengan properti `children` untuk menyusun empat widget `Text` (`Kolom 1` hingga `Kolom 4`) secara **vertikal** dari atas ke bawah.

### 4. `lib/row_widget.dart`
Menggunakan widget `Row` dengan properti `children` untuk menyusun empat widget `Text` (`Row 1` hingga `Row 4`) secara **horizontal** dari kiri ke kanan.

### 5. `lib/ui/produk_form.dart`
Halaman input data produk berbasis `StatefulWidget`:
- Menggunakan tiga `TextEditingController` (`_kodeProdukController`, `_namaProdukController`, `_hargaProdukController`) untuk menangkap teks yang diketik pengguna pada masing-masing `TextField`.
- Saat tombol `Simpan` (`ElevatedButton`) ditekan, nilai `harga` dikonversi dari `String` ke `int` menggunakan `int.parse(...)`, lalu aplikasi berpindah ke halaman `ProdukDetail` sambil mengirimkan ketiga data tersebut melalui konstruktor.

### 6. `lib/ui/produk_detail.dart`
Halaman `StatelessWidget` yang menerima parameter wajib (`required`) berupa `kodeProduk`, `namaProduk`, dan `hargaProduk`, lalu menampilkannya dalam `Column` menggunakan string interpolation (`$kodeProduk`, `$namaProduk`, `$hargaProduk`).

### 7. `lib/ui/produk_page.dart`
Halaman daftar produk menggunakan `ListView` yang berisi tiga widget `Card`. Setiap `Card` membungkus `ListTile` dengan properti `title` (nama produk: Kulkas, Playstation, Radio) dan `subtitle` (harga produk).

## Screenshot Hasil

### 1. Project Awal Flutter (Counter Demo)
![Flutter Demo Home Page](screenshots/01_flutter_demo_home.png)

### 2. Latihan Hello World & AppBar
![Hello World](screenshots/02_hello_world.png)

### 3. Latihan Widget Column
![Widget Column](screenshots/03_column_widget.png)

### 4. Latihan ListView Data Produk
![ListView Data Produk](screenshots/04_listview_produk.png)

## Cara Menjalankan
1. Jalankan `flutter create aplikasi_flutter_pertamaku` lalu salin folder `lib/` dan `pubspec.yaml` ini ke dalam proyek tersebut.
2. Jalankan `flutter pub get`.
3. Buka `lib/main.dart`, aktifkan halaman yang ingin diuji pada properti `home`, lalu jalankan `flutter run`.
