void main() {
  // using if else statements to determine grading system
  //  70-100 A, 60-69 B, 50-59 C, 45-49 D, 40-44 E, <40 F
  var grade = 22;
  if (grade < 40) {
    print('FAILED');
  } else if (grade < 45) {
    print('E');
  } else if (grade < 50) {
    print('D');
  } else if (grade < 60) {
    print('C');
  } else if (grade < 70) {
    print('B');
  } else if (grade < 100) {
    print('A');
  } else {
    print('This is not a valid grade');
  }

  // using switch case statements to determine the grading system
  //  70-100 A, 60-69 B, 50-59 C, 45-49 D, 40-44 E, <40 F
  var grade2 = 55;
  switch (grade2) {
    case < 40:
      print('FAILED');
    case < 45:
      print('E');
    case < 50:
      print('D');
    case < 60:
      print('C');
    case < 70:
      print('B');
    case < 100:
      print('A');
    default:
      print('Thats not a valid grade');
  }
}
