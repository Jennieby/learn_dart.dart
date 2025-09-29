// learning to manipulate functions...

void main() {
  printName(() {
    return 26;
  });
}

void printName(Function age) {
  print("my name is Jennifer and i am ${age()} years old");
}

// int printAge() {
//   return 26;
// }
