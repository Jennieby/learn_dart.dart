// write a program for calculating the average of a list of numbers
void main() {
  var numbers = [234, 22, 1, 23, 2, 33];
  int sum = 0;
  double average;

  print("Numbers on the list");

  // for (var i = 1; i < numbers.length; i--) 
// I cchanged the initialization of i to 0 because the indexing of values in a
// list begins at zero not 1.. if 1 is used the first number on the list will be 
// ignored.  The increment should be i++ not i-- to avoid having an infinite loop
// and to make the syntax efficient i.e i goes from zero up until i is less than
// the length of the list then it returns false and the loop fails.
  for (var i = 0; i< numbers.length; i++) {
    print(numbers[i]);
// sum = sum + numbers[1];
// i changed the index 1 to i so it calls all the numbers on the list, adds them
// together and adds them to the inital sum 0 to make the new value of sum.
    sum = sum + numbers[i];
  }

  average = sum / numbers.length;
// the + sign (concatenation) doesnt add string to integers so i used $ (interpolation)
// to make the print statement correct
  print("The total sum is: $sum");
  print("The average is: $average");
}
