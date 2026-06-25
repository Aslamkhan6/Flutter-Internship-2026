class student {
  String? name;
  int? age;
  double? height;
  student(name, age, height) {
    this.name = name;
    this.age = age;
    this.height = height;
  }

  void display() {
    print("Name: $name");
    print("Age: $age");
    print("Height: $height");
  }

  void greet() {
    print("Hello $name");
  }
}

class stu extends student {
  stu() : super("aslam", 20, 5.8);

  void greet2() {
    print("wellcome  ${name}");
  }
}

//method overriding
class Animal {
  void sound() {
    print("Animal sound");
  }
}

class Dog extends Animal {
  @override
  void sound() {
    print("Bark");
  }
}

//encapsualtion
class BankAccount {
  double _balance = 1000;

  double get balance => _balance;

  void deposit(double amount) {
    _balance += amount;
  }
}

//polymorphism
class aAnimal {
  void sound() {
    print("Animal sound");
  }
}

class duck extends aAnimal {
  @override
  void sound() {
    print(".....Quack");
  }
}

class Cat extends aAnimal {
  @override
  void sound() {
    print("Meow");
  }
}

//abstraction
abstract class Vehicle {
  void start();
}

class Car extends Vehicle {
  @override
  void start() {
    print("Car Started");
  }
}

void main() {
  //inheritance
  stu s = stu();
  s.display();
  s.greet();
  s.greet2();

//encapsulation
  BankAccount acc = BankAccount();

  acc.deposit(500);

  print(acc.balance);

  //polymorphism
  aAnimal duk = duck();
  aAnimal cat = Cat();
  duk.sound();
  cat.sound();

  //abstraction
  Car c = Car();
  c.start();
}
