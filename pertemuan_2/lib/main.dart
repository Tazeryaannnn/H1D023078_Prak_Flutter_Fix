import 'package:flutter/material.dart';
// Ganti import & properti home sesuai latihan yang ingin dijalankan:
// import 'package:aplikasi_flutter_pertamaku/hello_world.dart';
// import 'package:aplikasi_flutter_pertamaku/column_widget.dart';
// import 'package:aplikasi_flutter_pertamaku/row_widget.dart';
// import 'package:aplikasi_flutter_pertamaku/ui/produk_form.dart';
import 'package:aplikasi_flutter_pertamaku/ui/produk_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Aplikasi Flutter Pertama",
      debugShowCheckedModeBanner: false,
      // Pilihan halaman latihan Modul 2:
      // home: HelloWorld(),
      // home: ColumnWidget(),
      // home: RowWidget(),
      // home: ProdukForm(),
      home: ProdukPage(),
    );
  }
}
