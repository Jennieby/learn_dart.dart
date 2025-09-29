// Multiplication table using for and while loops
void main() {
  var header = 'MULTIPLICATION TABLE OF 5';
  print(header);
  // for (initialize; pass the condition; increment/decrement)
  for (var i = 0; i <= 12; i++) {
    print('5 x $i = ${i * 5}');
  }

  var secondHeader = 'MULTIPLICATION TABLE OF 5';
  print(secondHeader);
  /** initialize
   * while(pass the condition)
   * increment/decrement outside the condition but inside the curly bracket
   */

  var x = 0;
  while (x <= 12) {
    print('5 x $x = ${x * 5}');
    x++;
  }
}
