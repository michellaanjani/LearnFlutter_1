import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // Import ini
import 'package:flutter_web_app/bloc/bloc_increment.dart'; // Import BLoC Anda
import 'halaman1.dart';
import 'halaman2.dart';
import 'halaman3.dart';
import 'halaman4.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Bungkus MaterialApp dengan BlocProvider di sini
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => Bloc_increment()),
      ], // Inisialisasi BLoC Anda
      child: MaterialApp(
        title: 'Aplikasi Routing',
        initialRoute: '/',
        routes: {
          '/': (context) => const Halaman1(),
          '/halaman2': (context) => const Halaman2(),
          '/halaman3': (context) => const Halaman3(),
          '/halaman4': (context) => const Halaman4(),
        },
      ),
    );
  }
}
