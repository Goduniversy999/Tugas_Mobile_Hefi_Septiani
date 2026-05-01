import 'package:flutter/material.dart';
import 'halaman_a.dart';
import 'halaman_b.dart';
import 'halaman_c.dart';
import 'halaman_d.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: HalamanUtama()),
  );
}

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('5 Bagian'),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: Center(
        child: SizedBox(
          width: 400,
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            
            child: Column(
              mainAxisAlignment: MainAxisAlignment
                  .center, 
              mainAxisSize:
                  MainAxisSize.min, 
              children: [
                const Text(
                  "Pilih Menu:",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                
                SizedBox(
                  height: 400, 
                  child: GridView.count(
                    physics:
                        const NeverScrollableScrollPhysics(), 
                    crossAxisCount: 2,
                    crossAxisSpacing: 25,
                    mainAxisSpacing: 25,
                    childAspectRatio: 1.0,
                    shrinkWrap: true,
                    children: [
                      buatKotak(context, 'A', Colors.red, "Halaman A"),
                      buatKotak(context, 'B', Colors.green, "Halaman B"),
                      buatKotak(context, 'C', Colors.blue, "Halaman C"),
                      buatKotak(context, 'D', Colors.orange, "Halaman D"),
                    ],
                  ),
                ),
              ],
            ),
            
          ),
        ),
      ),
    );
  }

  
  Widget buatKotak(
    BuildContext context,
    String huruf,
    Color warna,
    String pesan,
  ) {
    return GestureDetector(
      onTap: () {
        if (huruf == 'A') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HalamanA()),
          );
        } else if (huruf == 'B') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HalamanB()),
          );
        } else if (huruf == 'C') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HalamanC()),
          );
        } else if (huruf == 'D') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HalamanD()),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: warna,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            huruf,
            style: const TextStyle(
              fontSize: 55,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
} 
