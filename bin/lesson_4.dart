import 'dart:ffi';

int totalCalls = 0;

void greet() {
  print('Hello!');
  print('Welcome to Dart programming!');
  totalCalls++;
}

void main() {
  greet();
  greet();
  greet();

  print('Total function calls: $totalCalls');

  int addNumbers(int a, int b, int c) {
    totalCalls++;
    return a + b + c;
  }

  double myDress = calculateDiscount(price: 2490);
  totalCalls++;
  print('Final price:$myDress');
  double myMomDress = calculateDiscount(price: 3500, discout: 35);
  totalCalls++;
  print('Final price: $myMomDress');
  double mySistry = calculateDiscount(price: 2500, discout: 25, tax: 10);
  totalCalls++;
  print('Final price: $mySistry');
}

void introduce(String name, int age) {
  print("My name is $name and I am $age years old.");
  totalCalls++;
}

void calculate() {
  introduce('Alex', 25);
  introduce('Kolya', 38);
  introduce('Anna', 10);

  print("Total calls: $totalCalls");
}

double calculateDiscount({
  required double price,
  double discout = 0,
  double tax = 0,
}) {
  return (price * discout / 100) + (price * tax / 100);
}

//Простите я не поняла как делать финальную задачу.
