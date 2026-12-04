import 'package:flutter/material.dart';
// Ganti home sesuai halaman yang ingin diuji pada Pertemuan 4:
// import 'package:tokokita/ui/registrasi_page.dart';
// import 'package:tokokita/ui/login_page.dart';
import 'package:tokokita/ui/produk_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Toko Kita',
      debugShowCheckedModeBanner: false,
      // Pilihan halaman uji Modul 4:
      // home: RegistrasiPage(),
      // home: LoginPage(),
      home: ProdukPage(),
    );
  }
}
