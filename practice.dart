void main() {
  // Starts with a list of numbers [2, 4, 6, 8, 10]
  // Uses a for loop to create a new list where each number is doubled
  // Prints both the original list and the new list


    List<int> numbers = [2, 4, 6, 8, 3, 5, 7, 9];
    var doubled = [];

    for (int num in numbers) {
      doubled.add(num + num);
    }

    print("Original list: $numbers");
    print("Doubled list: $doubled");

    List<int> figures = [2, 4, 6, 8, 3, 5, 7, 9];
    List<int> squared = [];

    for (int i = 0; i < figures.length; i++) {
      squared.add(figures[i] * figures[i]);
    }

    print("Original list: $figures");
    print("Squared list: $squared");

    //   Change this program so that it creates a list of only the even numbers from a primary list.

    List<int> values = [2, 4, 6, 8, 3, 5, 7, 9];
    var even = [];
    var odd = [];

    for (var figs in values) {
      if (figs % 2 == 0) {
        even.add(figs);
      } else {
        odd.add(figs);
      }
    }

    print(even);
    print(odd);

    for (var od in odd) {
      print(od);
    }


  List<String> weekdays = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday",
  ];

  print("The day of the week is: ${weekdays[0]}");
  print("The day of the week is: ${weekdays[1]}");
  print("The day of the week is: ${weekdays[2]}");
  print("The day of the week is: ${weekdays[3]}");
  print("The day of the week is: ${weekdays[4]}");
  print("The day of the week is: ${weekdays[5]}");
  print("The day of the week is: ${weekdays[6]}");
  try {
    for (var i = 0; i <= 10; i++) {
      print("now The day of the week is ${weekdays[i]}");
    }
  } catch (e) {
    print("this index does not exist");
  }

  }

  
