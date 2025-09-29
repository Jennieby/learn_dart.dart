void main() {
  print('Hello, World!');

  var age;

  age = 33;

  if (age >= 20) {
    print('child');
  } else {
    print('adult');
  }

  int a = 12;
  int b = 5;
  int sum = a + b;
  int minus = a - b;
  int times = a * b;
  double divide = a / b;

  print(
    'The sum of $a and $b is $sum\nThe difference of $a and $b is $minus\nThe product of $a and $b is $times\nThe quotient of $a and $b is $divide',
  );

  if (a % 2 == 0) {
    print('$a is even');
  } else {
    print('$a is odd');
  }

  int daysOfTheWeek = 6;
  switch (daysOfTheWeek) {
    case 1:
      print('Monday');
      break;
    case 2:
      print('Teusday');
      break;
    case 3:
      print('Wednesday');
      break;
    case 4:
      print('Thursday');
      break;
    case 5:
      print('Friday');
      break;
    case 6:
      print('Saturday');
      break;
    case 7:
      print('Sunday');
      break;
    default:
      print('Not a valid number');
  }
  var boy = 'Anthony';
  print(boy);
}
