// USE THIS TO LEARN LIST, SET AND MAPS OVER THE WEEKEND
void main() {
  // List
  List<String> names = [
    "Princess",
    "Harry",
    "Confidence",
    "Idiame",
    "Victoria",
  ];
  List<int> numbers = [
    3,
    6,
    444,
    32,
    35,
    36,
    7,
    8,
    97,
    5,
    0,
    0,
    7,
    5,
    8,
    7,
    5,
    4,
  ];
  int sum = 0;

  var state = [
    "Delta",
    "Lagos",
    "Ogun",
    "Osun",
    "Oyo",
    "Cross River",
    "Ebonyi",
    "Edo",
  ];

  print(names);
  print(numbers);
  print(state);

  for (int i = 0; i < numbers.length; i++) {
    sum = sum + numbers[i];
  }
  print(sum);

  
  // Set

  // Maps
}
