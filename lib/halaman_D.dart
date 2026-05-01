import 'package:flutter/material.dart';
import 'package:tugas_5_halaman/halaman_C.dart';

class HalamanD extends StatelessWidget {
  const HalamanD({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Layar D"), 
        backgroundColor: Colors.orange,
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
            const Text(
              "Ini Halaman Terakhir (D)",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            tombolNavigasi(context, "KEMBALI KE C", Colors.blue, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanC()),
              );
            }),

            const SizedBox(height: 20),

            tombolNavigasi(context, "MENU UTAMA", Colors.blueGrey, () {
              Navigator.of(context).popUntil((route) => route.isFirst);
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
          ),
        ),
      ),
    );
  }
}
