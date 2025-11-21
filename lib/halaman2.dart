import 'package:flutter/material.dart';
// 1. Import pustaka math untuk generator angka acak
import 'dart:math'; 

class Halaman2 extends StatefulWidget {
  const Halaman2({super.key});

  @override
  State<Halaman2> createState() => _Halaman2State();
}

class _Halaman2State extends State<Halaman2> {
  int _counter = 0;
  
  // Variabel untuk menyimpan warna latar belakang saat ini (dimulai dari putih)
  Color _backgroundColor = Colors.white;
  
  // Objek Random untuk menghasilkan angka acak
  final Random _random = Random();

  // 2. Metode untuk menghasilkan warna acak
  void _generateRandomColor() {
    setState(() {
      // Color.fromARGB(alpha, red, green, blue)
      // nextInt(256) menghasilkan angka acak dari 0 hingga 255
      _backgroundColor = Color.fromARGB(
        255, // Alpha (Opacity), 255 = fully opaque
        _random.nextInt(256), // Red value
        _random.nextInt(256), // Green value
        _random.nextInt(256), // Blue value
      );
    });
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
      _generateRandomColor(); // Panggil fungsi generate warna acak
    });
  }
  
  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
        _generateRandomColor(); // Panggil fungsi generate warna acak
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Halaman 2 (Warna Acak)'),
      ),
      
      // Gunakan AnimatedContainer untuk transisi warna yang halus
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500), 
        color: _backgroundColor, // Gunakan variabel state warna acak di sini
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Sesuaikan style teks agar tetap terbaca di berbagai warna latar belakang
              Text(
                'Anda menekan tombol sebanyak:',
                style: TextStyle(
                  color: _backgroundColor.computeLuminance() > 0.5 ? Colors.black87 : Colors.white70,
                  fontSize: 18,
                  fontWeight: FontWeight.bold
                ), 
              ),
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: _backgroundColor.computeLuminance() > 0.5 ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold
                ),
              ),
            ],
          ),
        ),
      ),
      
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          FloatingActionButton(
            onPressed: _decrementCounter,
            tooltip: 'Decrement',
            heroTag: 'decrementButton',
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Increment',
            heroTag: 'incrementButton',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
