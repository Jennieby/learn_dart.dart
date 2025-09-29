void main() {
  Person person1 = Doctor(
    name: "Oke",
    age: 27,
    gender: "Female",
    specialty: "pediatrics",
  );
  person1.introduction();

  var person2 = Teacher(name: "Stephanie", age: 27, course: "Chemistry");
  person2.introduction();
}

abstract class Person {
  String name;
  int age;
  String gender;

  Person({
    required this.name,
    required this.age,
    this.gender = "not specified",
  });
  void introduction();
}

class Teacher extends Person {
  String course;
  Teacher({
    required super.name,
    required super.age,
    super.gender,
    required this.course,
  });

  void introduction() {
    print("My name is $name\nI am $age years old\nI teach $course\nGender:$gender");
  }
}

class Doctor extends Person {
  String specialty;
  Doctor({
    required super.name,
    required super.age,
    required super.gender,
    this.specialty = "not specialized",
  });
  void introduction() {
    print(
      "My name is $name\nI am $age years old\nI am $gender\nSpecialty: $specialty",
    );
  }
}
