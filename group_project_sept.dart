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

void main() {
  print(
    "Hi there! Welcome to my area calculator \n,Here are the list of available shapes \n 1. Circle\n 2. Rectangle\n 3. Triangle \nPlease enter the shape you want to calculate the area for",
  );

  String? userInput = stdin.readLineSync() ?? "User input cannot be null";
  // Adjust code so if user input when asked for radius value is string it can return invalid input
  switch (userInput.toLowerCase()) {
    case "circle":
      print("please enter the radius of the circle");
      var radius = double.tryParse(stdin.readLineSync()!);
      if (radius is double) {
        Circle circle = Circle(radius);
        print("The area of the circle is ${circle.area()}");
      } else {
        print("Not a valid number");
      }
      break;
    case "rectangle":
      print("please enter the length of the rectangle");
      var length = double.tryParse(stdin.readLineSync()!);
      if (length is double) {
        print("please enter the width of the rectangle");
        var width = double.tryParse(stdin.readLineSync()!);
        if (width is double) {
          Rectangle rectangle = Rectangle(length, width);
          print("The area of the rectangle is ${rectangle.area()}");
        } else {
          print("invalid input, please enter a number");
        }
      } else {
        print("invalid input, please enter a number");
      }

      break;
    case "triangle":
      print("please enter the base of the triangle");
      var base = double.tryParse(stdin.readLineSync()!);
      if (base is double) {
        print("please enter the height of the rectangle");
        var height = double.tryParse(stdin.readLineSync()!);
        if (height is double) {
          Triangle triangle = Triangle(base, height);
          print("The area of the triangle is ${triangle.area()}");
        } else {
          print("invalid input, please enter a number");
        }
      }else {
        print("invalid input, please enter a number");
      }
    default:
      print("Invalid Input");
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
