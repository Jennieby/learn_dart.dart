/*Create an abstract class Vehicle with: 
 
 Fields: brand (String) and speed (int). 
 
 An abstract method move() that must be implemented by subclasses. 
 
 
 
 Create two mixins: 
 
 Electric → adds a method chargeBattery(). 
 
 FuelPowered → adds a method refuel(). 
 
 
 
 Create concrete classes: 
 Car that extends Vehicle and mixes in FuelPowered. 
 Bike that extends Vehicle (no mixins). 
 ElectricScooter that extends Vehicle and mixes in Electric.

In main(): create a list of different vehicles
*/
void main() {
  List<Vehicle> vehicles = [
    Car(brand: "Toyota", speed: 80),
    Bike(brand: "FourRunner", speed: 120),
    ElectricScooter(brand: "Chinese", speed: 30),
  ];

  /* if (vehicle is Car) {
      vehicle.move();
      vehicle.refuel();
    }
    if (vehicle is Bike) {
      vehicle.move();
    }
    if (vehicle is ElectricScooter) {
      vehicle.move();
      vehicle.chargeBattery();
    }
*/

  for (var vehicle in vehicles) {
    vehicle.move();

    if (vehicle is Car) {
      vehicle.refuel();
    }
    if (vehicle is ElectricScooter) {
      vehicle.chargeBattery();
    }
  }
}

abstract class Vehicle {
  String brand;
  int speed;

  Vehicle({required this.brand, required this.speed});

  void move() {
    print("$brand moves at $speed km/hr");
  }
}

mixin Electric {
  void chargeBattery() {
    print("Plug in to charge....");
  }
}
mixin FuelPowered {
  void refuel() {
    print("Fuel guage is low, please refuel");
  }
}

class Car extends Vehicle with FuelPowered {
  Car({required super.brand, required super.speed});
}

class Bike extends Vehicle {
  Bike({required super.brand, required super.speed});
}

class ElectricScooter extends Vehicle with Electric {
  ElectricScooter({required super.brand, required super.speed});
}
