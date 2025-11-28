abstract class State_increment{}

class State_increment_initial extends State_increment{}
class State_increment_update extends State_increment{
  final int number;
  State_increment_update(this.number);
}

class State_decrement_initial extends State_increment{}
class State_decrement_update extends State_increment{
  final int number;
  State_decrement_update(this.number);
}

class State_multiplication_initial extends State_increment{}
class State_multiplication_update extends State_increment{
  final int number;
  State_multiplication_update(this.number);
}