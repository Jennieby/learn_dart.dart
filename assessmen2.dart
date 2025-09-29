// multiplication table from 1-10
void main() {
  //i started the initialization from thr first requied value (1) instead of 3
  //  i gave num an increment of ++ to increase the value at each loop by 1 till it fails at 10
  
  for (int num = 1; num <= 10; num++) {
    print("Multiplication table of $num");
// i changed the condition of i from i >=10 to i>=10 because the value of i will increase
// from 1 to 10 and i >=10 already returns false from the first run so the loop will not even begin to run at all
// i changed the increment from i+- to a valid i++ so the value of i increases by one each time
    for (int i = 1; i <= 10; i++) {

    // ichanged the print statement to print num x i instead of the index of the number as previously written
    // and changed the plus sign in the result to multiplication so the resukt is accurate
      print("$num x $i = ${num * i}");
    }
  }
}
