class Person {
  String name;
  int age;
  String city;

  Person(this.name, this.age, this.city);

  void printInfo() {
    print('Name: $name, Age: $age, City: $city');
  }
}

class Rectangle {
  double width;
  double height;

  Rectangle(this.width, this.height);

  double area() {
    return width * height;
  }

  double perimeter() {
    return 2 * (width + height);
  }
}

class BankAccount {
  String owner;
  double balance;

  BankAccount(this.owner, this.balance);

  BankAccount.empty(this.owner) : balance = 0;

  void deposit(double amount) {
    balance += amount;
    print('$owner deposited $amount');
    print('Balance after deposit: $balance');
  }

  void withdraw(double amount) {
    balance -= amount;
    print('$owner withdrew $amount');
    print('Balance after withdrawal: $balance');
  }
}

class Student {
  String name;
  List<double> grades;

  Student(this.name, this.grades);

  double average() {
    double sum = 0;

    for (double grade in grades) {
      sum += grade;
    }

    return sum / grades.length;
  }

  String status() {
    if (average() >= 60) {
      return 'Pass';
    }
    return 'Fail';
  }
}

class Product {
  String name;
  double price;
  bool inStock;

  Product(this.name, this.price, {this.inStock = true});

  Product.outOfStock(this.name, this.price) : inStock = false;

  @override
  String toString() {
    return 'Product: $name, Price: $price, In Stock: $inStock';
  }
}

void main() {


  Person p1 = Person('Laila', 20, 'Cairo');
  Person p2 = Person('Ali', 22, 'Alexandria');

  p1.printInfo();
  p2.printInfo();

 
 
  Rectangle rect = Rectangle(5, 3);

  print('Area: ${rect.area()}');
  print('Perimeter: ${rect.perimeter()}');

 
  BankAccount account = BankAccount.empty('Mira');

  account.deposit(1000);
  account.withdraw(300);

 
 
  Student student = Student('Mazen', [80, 90, 70, 60]);

  print('Average: ${student.average()}');
  print('Status: ${student.status()}');



  Product product1 = Product('Laptop', 15000);
  Product product2 = Product('Mouse', 250);
  Product product3 = Product.outOfStock('Keyboard', 500);

  print(product1);
  print(product2);
  print(product3);
}