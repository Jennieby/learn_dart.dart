/* 1. Create a Car class with the following:
A named constructor that takes brand and year and model that sets year to 1990 by default.
Add a method which calculates the age of the car and prints
 itInstantiate both and print their details.

5. (The room is expected to discuss and share a response for this question) 
Imagine you are designing a Car class for a ride-hailing app.
What fields and methods would you include?
How would you use constructors to handle a  brand-new car being registered?
*/
void main() {
  var car1 = Car(brand: "Toyota", model: "Corolla");
  print(
    "The car brand is: ${car1.brand}\nThe car model is: ${car1.model}\nThe year is ${car1.year}",
  );

  print("The car is ${car1.carAge()} years old");
}

class Car {
  String brand;
  String model;
  int year;

  Car({required this.brand, required this.model, this.year = 1990});

  int carAge() {
    DateTime today = DateTime.now();
    int age = today.year - year;

    return age;
  }
}




