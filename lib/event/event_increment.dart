abstract class Event_increment{}

class Event_increment_tambahNumber extends Event_increment{
  final int nilaiInput;
  // Constructor untuk menerima input
  Event_increment_tambahNumber(this.nilaiInput);
}

class Event_decrement_kurangNumber extends Event_increment{
  final int nilaiInput;
  // Constructor untuk menerima input
  Event_decrement_kurangNumber(this.nilaiInput);
}

class Event_multiplication_kurangNumber extends Event_increment{
  final int nilaiInput;
  // Constructor untuk menerima input
  Event_multiplication_kurangNumber(this.nilaiInput);
}

