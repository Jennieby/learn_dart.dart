/*3.Write a function int divide(int a, int b) that:
Throws an exception when b == 0.
Otherwise returns the result of a ~/ b.
Call it inside try-catch-finally and print messages for success, error, and cleanup.*/

void main() {
  try {
    print(division(10, 4));
  } catch (e) {
    print(e);
  } finally {
    print("code complete");
  }
}

int division(int a, int b) {
  
  if (b == 0) {
    throw Exception("Denominator cannot be equal to 0");
  }
 int divide = a ~/ b;
  return divide;
}
