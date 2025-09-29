// write a program that requires a user to input a number
// from 1-100 aimed at quessing what the computer gives
// the code should return a hint that tells the user if
// the number quessed is higher or lower than what the
// computer quessed!

import 'dart:io';
import 'dart:math';

void main() {
  // Math synatx to tell the computer to guess a number
  // +1 ia added so the number starts from 1 to 100
  var numberToBeGuessed = Random().nextInt(100) + 1;

  // This will ask the user to guess a number
  print("Hello there " + userName("Jennie") + ", please enter a number");

  // creates an inginite loop that keeps running till the number guessed is correct
  while (true) {
    // this prints the space for the user to guess the number
    String? userInput = stdin.readLineSync();

    if (userInput == null) {
      print("Please enter a valid number");
      continue;
    }

    // Converting the userinput from string to int so that the conditional
    //statementv can work by comparing the value as a number
    // ??0 means if the input cannnot be converted to an integer it should be takn as zero
    int guessToNum = int.tryParse(userInput) ?? 0;

    // making the conditional statemet

    if (guessToNum > numberToBeGuessed) {
      print("lower");
    } else if (guessToNum < numberToBeGuessed) {
      print("higher");
    } else if (guessToNum == numberToBeGuessed) {
      print("correct!");
      break;
    } else {
      print("not a valid number");
    }
    
  }
  
  
}

String userName([String name = "Anonymous"]) {
  return (name);
}
// why is the code not ending!!! it keeps re running infinitely