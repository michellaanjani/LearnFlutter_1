import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_app/event/event_increment.dart';
import 'package:flutter_web_app/state/state_increment.dart';

class Bloc_increment extends Bloc<Event_increment, State_increment>{
  int number = 0;

  Bloc_increment() : super(State_increment_initial()) {
    on<Event_increment_tambahNumber>(onTambahNumber);
    on<Event_decrement_kurangNumber>(onKurangNumber);
    on<Event_multiplication_kurangNumber>(onKaliNumber);
  }

  void onTambahNumber(Event_increment_tambahNumber event, 
  Emitter<State_increment> emit) {
      // Menambah sesuai nilai input yang dibawa event
      number += event.nilaiInput; 
      emit(State_increment_update(number));
  }

  void onKurangNumber(Event_decrement_kurangNumber event, 
  Emitter<State_increment> emit) {
      // Mengurang sesuai nilai input yang dibawa event
      number -= event.nilaiInput;
      emit(State_increment_update(number)); // Pastikan pakai State_increment_update
  }
  void onKaliNumber(Event_multiplication_kurangNumber event, 
  Emitter<State_increment> emit) {
      // Mengalikan sesuai nilai input yang dibawa event
      number *= event.nilaiInput;
      emit(State_increment_update(number)); // Pastikan pakai State_increment_update
  }
}