import 'package:flutter/material.dart';

class Halaman1 extends StatelessWidget {
  const Halaman1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman 1 (Home)'),
        backgroundColor: const Color.fromARGB(255, 255, 200, 100),
      ),
      body: Container(
        color: const Color.fromARGB(255, 255, 242, 223),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Selamat Datang di Halaman 1!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 20),
            const Icon(
              Icons.star,
              size: 50,
              color: Colors.amber,
            ),
            const SizedBox(height: 40),

            // --- ElevatedButton ke Halaman 2 ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0),
              child: ElevatedButton( // <-- Diubah menjadi ElevatedButton
                onPressed: () {
                  Navigator.pushNamed(context, '/halaman2');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 181, 107), // Warna latar belakang biru
                  foregroundColor: Colors.white, // Warna teks putih
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('Pergi ke Halaman 2'),
              ),
            ),
            const SizedBox(height: 20), // Jarak antar tombol

            // --- ElevatedButton ke Halaman 3 ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0),
              child: ElevatedButton( // <-- Diubah menjadi ElevatedButton
                onPressed: () {
                  Navigator.pushNamed(context, '/halaman3');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 233, 125), // Warna latar belakang hijau
                  foregroundColor: const Color.fromARGB(255, 0, 0, 0), // Warna teks putih
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('Pergi ke Halaman 3'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
