import 'package:flutter/material.dart';
import 'halaman_b.dart';

class HalamanA extends StatelessWidget {
  const HalamanA({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Layar A"), 
        backgroundColor: Colors.red,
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
            tombolNavigasi(context, "LANJUT KE B", Colors.green, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanB()),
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
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
