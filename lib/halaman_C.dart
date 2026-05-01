import 'package:flutter/material.dart';
import 'package:tugas_5_halaman/halaman_B.dart';
import 'halaman_d.dart';

class HalamanC extends StatelessWidget {
  const HalamanC({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Layar C"), 
        backgroundColor: Colors.blue,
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
            tombolNavigasi(context, "LANJUT KE D", Colors.orange, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanD()),
              );
            }),

            const SizedBox(height: 20),

            tombolNavigasi(context, "KEMBALI KE B", Colors.green, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanB()),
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
