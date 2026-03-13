import 'package:flutter/material.dart';
import '../models/menu.dart';

class OrderPage extends StatefulWidget{
  final Menu menu;
  const OrderPage({super.key, required this.menu});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {

  int jumlah = 1;

  @override
  Widget build(BuildContext context) {

    int total = widget.menu.harga * jumlah;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Menu"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            Image.asset(
              widget.menu.gambar,
              height: 200,
            ),

            const SizedBox(height: 10),

            Text(
              widget.menu.nama,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text("Harga: Rp ${widget.menu.harga}"),

            const SizedBox(height: 20),

            /// JUMLAH
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: (){
                    if(jumlah > 1){
                      setState(() {
                        jumlah--;
                      });
                    }
                  },
                ),

                Text(
                  jumlah.toString(),
                  style: const TextStyle(fontSize: 20),
                ),

                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: (){
                    setState(() {
                      jumlah++;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// TOTAL
            Text(
              "Total: Rp $total",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            /// SUBMIT
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),

                onPressed: () {

                  ScaffoldMessenger.of(context).showSnackBar(

                    const SnackBar(
                      content: Text("Pesanan telah ditambahkan"),
                      backgroundColor: Colors.green,
                    ),

                  );

                },

                child: const Text("Submit"),
              ),
            )

          ],
        ),
      ),
    );
  }
}