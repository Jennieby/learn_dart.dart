// wrte a program that prints out the names in ythe list of names in uppercase
void main(){
  // i removed the semicolon outside the square bracket
  var names = ["ADa", "tundE", "joy", "", "Cynthia", null, "chioMa"];
  print ("Original names : $names");

// i corrected the for statement by first changing the condition to a less than 
// because if i is greater than names. length and i is = 0, the loop will fail because it returns false
// i changed the increment to i++ so the value of i increases by one until it fails when it is =names.length
  for (int i = 0; i < names.length; i++){
    // i changed j in the square bracket to i so current = the values in the list 
  var current = names[i];

  // there were three conditions that needed to be considered in the if statement
  // the null, empty names and the names that were stated. the previos code only
  // accounted for the empty names and changing the stated names to upper case so
  // i added a logical operator that says if the string is empty or null then it 
  // should be recognized and print skipping empty name

  if (current==null || current.isEmpty){
     print("skipping empty name");
  }else {
     print(current.toUpperCase());
     }
  
  }

  print ("All names printed successfully");
}