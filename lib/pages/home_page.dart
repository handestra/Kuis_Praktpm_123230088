import 'package:flutter/material.dart';
import 'package:kuis_praktpm_123230088/pages/about_page.dart';
import '../models/menu.dart';
import 'order_page.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {

  HomePage({super.key});

  final List<Menu> menuList = [
    Menu(nama: "Nasi Goreng", harga: 15000, gambar: "assets/piring.png"),
    Menu(nama: "Mi Ayam", harga: 25000, gambar: "assets/piring.png"),
    Menu(nama: "Sate Ayam", harga: 18000, gambar: "assets/piring.png"),
    Menu(nama: "Bakso", harga: 22000, gambar: "assets/piring.png"),
    Menu(nama: "Soto Ayam", harga: 22000, gambar: "assets/piring.png"),
    Menu(nama: "Gado-Gado", harga: 22000, gambar: "assets/piring.png"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       backgroundColor: Color.fromARGB(255, 90, 181, 130),
        title: Text("Food Menu"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: (){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context)=>LoginPage()),
              );
            },
          )
        ],
      ),


      body: Column(
        children: [

          Text("Selamat Datang Admin",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: (30)),),
          
          ElevatedButton(
                child: Text("Klik untuk halaman about"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AboutPage()),
                  );
                },
              ),
          
          Expanded(
            
            child: ListView.builder(
              itemCount: menuList.length,
              itemBuilder: (context,index){

                final menu = menuList[index];

                return Card(
                  child: ListTile(
                    leading: Image.asset(menu.gambar,width:50),
                    title: Text(menu.nama),
                    subtitle: Text("Rp ${menu.harga}"),
                    trailing: ElevatedButton(
                      child: Text("Pesan"),
                      onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context)=>OrderPage(menu: menu),
                          ),
                        );
                      },
                    ),
                  ),
                );

              },
            ),
          )
        ],
      ),
    );
  }
}