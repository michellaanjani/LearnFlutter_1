import 'package:flutter/material.dart';

class Halaman1 extends StatelessWidget {
  const Halaman1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Homepage (Home)'),
        backgroundColor: const Color.fromARGB(255, 255, 200, 100),
      ),
      body: Container(
        width: double.infinity,                 // <-- Pastikan full width
        color: const Color.fromARGB(255, 255, 242, 223),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Selamat Datang di Homepage!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 20),

            const Icon(
              Icons.star,
              size: 50,
              color: Colors.amber,
            ),

            const SizedBox(height: 40),

            // BUTTON 1
            SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/halaman2'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 181, 107),
                  foregroundColor: const Color.fromARGB(255, 0, 0, 0),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('Pergi ke Halaman 1 Increment'),
              ),
            ),

            const SizedBox(height: 20),

            // BUTTON 2
            SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/halaman3'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 233, 125),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('Pergi ke Halaman 2 Decrement'),
              ),
            ),

            const SizedBox(height: 20),

            // BUTTON 3
            SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/halaman4'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 192, 255, 125),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('Pergi ke Halaman 3 Multiplication'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
