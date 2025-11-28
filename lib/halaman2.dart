import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_app/bloc/bloc_increment.dart';
import 'package:flutter_web_app/event/event_increment.dart';
import 'package:flutter_web_app/state/state_increment.dart';

class Halaman2 extends StatefulWidget {
  const Halaman2({super.key});

  @override
  State<Halaman2> createState() => _Halaman2State();
}

class _Halaman2State extends State<Halaman2> {
  // 1. Buat controller untuk TextField
  final TextEditingController _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose(); // Bersihkan memori saat halaman ditutup
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<Bloc_increment, State_increment>(
      builder: (context, state) {
        // Kita pass _inputController ke fungsi _halaman2
        int currentNumber = 0;
        
        if (state is State_increment_update){
          currentNumber = state.number;
        }
        
        return _halaman2(context, currentNumber, _inputController);
      },
    );
  }
}

// Tambahkan parameter controller di sini
Widget _halaman2(BuildContext context, int number, TextEditingController controller){
  return Scaffold(
    backgroundColor: const Color.fromARGB(255, 255, 232, 208),
    appBar: AppBar(
      backgroundColor: const Color.fromARGB(255, 255, 181, 107),
      title: Text("Halaman 1 - Bloc Increment Input"),
    ),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0), // Beri jarak biar rapi
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              number.toString(),
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            
            SizedBox(height: 20),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: (){
                    // 4. Ambil text, ubah jadi int, lalu kirim ke event
                    int nilai = int.tryParse(controller.text) ?? 0;
                    context.read<Bloc_increment>().add(Event_increment_tambahNumber(nilai));
                  }, 
                  child: Text("Tambah"),
                ),
              ],
            ),

            SizedBox(height: 20),
          
            // Bungkus TextField dengan SizedBox agar lebarnya tetap (misal 300)
            SizedBox(
              width: 300, 
              child: TextField(
                controller: controller,
                textAlign: TextAlign.center, // Biar teks input ada di tengah
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Masukkan Angka (misal: 5)",
                  hintText: "2",
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}