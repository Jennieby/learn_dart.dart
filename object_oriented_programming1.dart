// Learning CLASSS
/*	1.	Define a class named Car.
	2.	The Car should have the following properties (data/attributes):
	•	brand (String)
	•	model (String)
	•	year (int)
	3.	The Car should have the following methods (behavior):
	•	displayInfo() → prints the car’s brand, model, and year.
	•	isOld() → returns true if the car’s year is less than 2015, otherwise false.
	4.	In main(), create two Car objects with different details.
	5.	Call their methods and print the results.
*/

void main() {
  var car1 = Car("Toyota", "Corolla", 2010);
  print(car1.brand);
}

// write for named and unnamed constructors
class Car {
  String brand;
  String model;
  int year;

  Car(this.brand, this.model, this.year);

  
}

// FIRST SOLUTION ATTEMPT
// void main() {
//   var toyota = car();
//   print(toyota.displayInfo("Toyota", "Corolla", 2010));
//   print("Is old? ${toyota.isOld(2010)}");
//   var tesla = car();
//   print(tesla.displayInfo("Tesla", "Model 3", 2021));
//   print("Is old? ${tesla.isOld(2021)}");
// }

// class car {
//   String brand = "Brand";
//   String model = "Model";
//   int year = 0;

//   Map<String, String> displayInfo(String brand, String model, int year) {
//     this.brand = brand;

//     Map<String, String> info = {
//       "Brand": "$brand",
//       "Model": "$model",
//       "Year": "$year",
//     };
//     return info;
//   }

//   bool isOld(year) {
//     if (year < 2015) {
//       return true;
//     } else {
//       return false;
//     }
//   }
// }
