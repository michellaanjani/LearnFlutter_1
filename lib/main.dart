import 'package:flutter/material.dart';
import 'halaman1.dart';
import 'halaman2.dart';
import 'halaman3.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Routing',
      initialRoute: '/',
      routes: {
        '/': (context) => const   Halaman1(),
        '/halaman2': (context) => const Halaman2(),
        '/halaman3': (context) => const Halaman3(),
      },
    );
  }
}
