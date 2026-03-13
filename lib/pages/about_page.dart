
import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  final List script = [
    {"teks": "ini"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About Page")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Image.asset('assets/customerService.png', width: 200),
              Text(
                "Ini adalah Halaman About",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: (30)),
              ),
              Text(""),
              Text("Pertanyaan Umum (FAQ)", style: TextStyle(fontSize: (15))),
              Text(
                "Temukan jawaban atas berbagai pertanyaan yang sering ditanyakan oleh pengguna mengenai penggunaan aplikasi ini. Dari proses pendaftaran, cara membeli barang, hingga pengaturan akun, semua jawaban ada di sini untuk mempermudah pengalaman Anda.",
                style: TextStyle(fontSize: (15)),
              ),
              Text(""),
              Text("Panduan Penggunaan", style: TextStyle(fontSize: (15))),
              Text(
                "Pelajari langkah demi langkah cara menggunakan fitur-fitur aplikasi kami. Panduan ini akan membantu Anda memahami bagaimana memaksimalkan penggunaan aplikasi, mulai dari mencari produk hingga menyelesaikan transaksi dengan mudah.",
                style: TextStyle(fontSize: (15)),
              ),
              Text(""),
              Text("Kontak dukungan", style: TextStyle(fontSize: (15))),
              Text(
                "Jika Anda membutuhkan bantuan lebih lanjut, tim dukungan kami siap membantu. Anda dapat menghubungi kami melalui email, telepon, atau live chat. Kami berkomitmen untuk memberikan solusi terbaik bagi setiap masalah atau pertanyaan yang Anda miliki.",
                style: TextStyle(fontSize: (15)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
