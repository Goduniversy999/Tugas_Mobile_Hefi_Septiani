import 'package:flutter/material.dart';
import 'package:tugas_5_halaman/halaman_A.dart';
import 'halaman_c.dart';

class HalamanB extends StatelessWidget {
  const HalamanB({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Layar B"), 
        backgroundColor: Colors.green,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            tombolNavigasi(context, "LANJUT KE C", Colors.blue, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanC()),
              );
            }),

            const SizedBox(height: 20),

            tombolNavigasi(context, "KEMBALI KE A", Colors.red, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanA()),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget tombolNavigasi(
    BuildContext context,
    String teks,
    Color warna,
    VoidCallback aksi,
  ) {
    return GestureDetector(
      onTap: aksi,
      child: Container(
        width: 200,
        height: 80,
        decoration: BoxDecoration(
          color: warna,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(
            teks,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
