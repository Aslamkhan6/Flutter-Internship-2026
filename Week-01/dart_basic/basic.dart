void main() {
  // datatype
  String name = "aslma khan";
  int age = 20;
  double height = 5.8;
  bool isstudent = true;

  print("Name: $name");
  print("Age: $age");
  print("Height: $height");
  print("Is Student: $isstudent");

  // operators
  int a = 10;
  int b = 20;
  print("sum is: ${a + b}");
  print("difference is: ${a - b}");
  print("product is: ${a * b}");
  print("quotient is: ${a / b}");

  // conditional statements
   age = 20;
  if (age > 18) {
    print("You are eligible to vote");
  } else {
    print("You are not eligible to vote");
  }

  // loops
  for (int i = 0; i < 5; i++) {
    print("Value of i is: $i");
  }

  int j = 0;
  while (j < 5) {
    print("Value of j is: $j");
    j++;
  }

  do {
    print("you are eligible for this...");
  } while (age == 0);

  //functions
   a = 9;
  b = 10;
  sum(a, b);
  greet("aslam khan");

  // // array/list
  List<String> names = ["abc", "def", "ghi"];
  for (String name in names) {
    print(name);
  }
  print(names[0]);

  // map

  Map<dynamic, dynamic> student = {"name": "aslam", "age": 20, "height": 5.8};

  print(student["name"]);
  print(student["age"]);
  print(student["height"]);

names.forEach((name) {
  print(name);
});
}

void sum(int a, int b) {
  print("the sum is : ${a + b}");
}

void greet(String name) {
  print("hello $name");
}
