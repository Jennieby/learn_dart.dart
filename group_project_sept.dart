/*Create a program which calculates the area of a shape the user enters.
Requirements: 
 Create an abstract class Shape with an abstract method double area(). 
 Create concrete classes: 
A shape and field the team will choose
 Circle (field: radius). 
 Rectangle (fields: length, width). 
 Triangle (fields: base, height).
 Each must override the area() method. 
 In main(): creatively come up with a console experience in order for users to test it.*/
import 'dart:io';
import 'dart:math';

// help fix the continue and breaks after wrapping it in a for loop
void main() {
  print("Hi there! Welcome to my area calculator ");
  while (true) {
    print(
      "\nPlease enter the shape you want to calculate the area for \n Here is a list of available shapes \n 1. Circle\n 2. Rectangle\n 3. Triangle \n 4. Exit the calculator",
    );

    String? userInput = stdin.readLineSync() ?? "User input cannot be null";
    // Adjust code so if user input when asked for radius value is string it can return invalid input
    switch (userInput.toLowerCase()) {
      case "circle":
      case "1":
        print("Enter the radius of the circle");
        var radius = double.tryParse(stdin.readLineSync()!);
        if (radius is double) {
          Circle circle = Circle(radius);
          print("The area of the circle is ${circle.area()}");
          continue;
          // change continue to break if youu want the application to end after a successful calculation
        } else {
          print("invalid input, please enter a number");
        }
        continue;

      case "rectangle":
      case "2":
        print("Enter the length of the rectangle");
        var length = double.tryParse(stdin.readLineSync()!);
        if (length is double) {
          print("Enter the width of the rectangle");
          var width = double.tryParse(stdin.readLineSync()!);
          if (width is double) {
            Rectangle rectangle = Rectangle(length, width);
            print("The area of the rectangle is ${rectangle.area()}");
            continue;
            // change continue to break if youu want the application to end after a successful calculation
          } else {
            print("invalid input, please enter a number");
            continue;
          }
        } else {
          print("invalid input, please enter a number");
          continue;
        }

      case "triangle":
      case "3":
        print("Enter the base of the triangle");
        var base = double.tryParse(stdin.readLineSync()!);
        if (base is double) {
          print("Enter the height of the triangle");
          var height = double.tryParse(stdin.readLineSync()!);
          if (height is double) {
            Triangle triangle = Triangle(base, height);
            print("The area of the triangle is ${triangle.area()}");
            continue; 
            // change continue to break if youu want the application to end after a successful calculation
          } else {
            print("invalid input, please enter a number");
            continue;
          }
        } else {
          print("invalid input, please enter a number");
          continue;
        }

      case "Exit":
      case "4":
        print("Thank you for using my Calculator");
        return;

      default:
        print("Invalid Input, Select a shape from the menu");
        continue;
    }
    
  }
}

abstract class Shape {
  double area();
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);
  double area() {
    double areaOfCircle = pi * radius * radius;
    return areaOfCircle;
  }
}

class Rectangle extends Shape {
  double length;
  double width;

  Rectangle(this.length, this.width);
  double area() {
    double areaOfRectangle = length * width;
    return areaOfRectangle;
  }
}

class Triangle extends Shape {
  double base;
  double height;

  Triangle(this.base, this.height);
  double area() {
    double areaOfTriangle = 1 / 2 * base * height;
    return areaOfTriangle;
  }
}

class Square extends Shape {
  double area() {
    return 0;
  }
}

class Sphere extends Shape {
  double area() {
    return 0;
  }
}

class Trapezium extends Shape {
  double area() {
    return 0;
  }
}
/*void main() {
  print(" Welcome to the Area Calculator");

  while (true) {
    print("\nChoose a shape to calculate its area:");
    print("1. Circle");
    print("2. Rectangle");
    print("3. Triangle");
    print("4. Exit");

    // Read user input
    String? userInput = stdin.readLineSync();

    switch (userInput?.toLowerCase()) {
      case "1":
      case "circle":
        print("Enter the radius of the circle:");
        double? radius = double.tryParse(stdin.readLineSync()!);
        if (radius != null) {
          Circle circle = Circle(radius);
          print("The area of the circle is ${circle.area()}");
        } else {
          print("Invalid input! Please enter a number.");
        }
        break;

      case "2":
      case "rectangle":
        print("Enter the length of the rectangle:");
        double? length = double.tryParse(stdin.readLineSync()!);
        print("Enter the width of the rectangle:");
        double? width = double.tryParse(stdin.readLineSync()!);
        if (length != null && width != null) {
          Rectangle rectangle = Rectangle(length, width);
          print("The area of the rectangle is ${rectangle.area()}");
        } else {
          print("Invalid input! Please enter numbers.");
        }
        break;

      case "3":
      case "triangle":
        print("Enter the base of the triangle:");
        double? base = double.tryParse(stdin.readLineSync()!);
        print("Enter the height of the triangle:");
        double? height = double.tryParse(stdin.readLineSync()!);
        if (base != null && height != null) {
          Triangle triangle = Triangle(base, height);
          print("The area of the triangle is ${triangle.area()}");
        } else {
          print("Invalid input! Please enter numbers.");
        }
        break;

      case "4":
      case "exit":
        print("Thank you for using the Area Calculator.");
        return; // End program

      default:
        print("Invalid choice! Please select 1, 2, 3, or 4.");
    }
  }
}

// Abstract class Shape
abstract class Shape {
  double area();
}

// Circle class
class Circle extends Shape {
  double radius;
  Circle(this.radius);

  @override
  double area() => pi * radius * radius;
}

// Rectangle class
class Rectangle extends Shape {
  double length;
  double width;
  Rectangle(this.length, this.width);

  @override
  double area() => length * width;
}

// Triangle class
class Triangle extends Shape {
  double base;
  double height;
  Triangle(this.base, this.height);

  @override
  double area() => 0.5 * base * height;
}*/