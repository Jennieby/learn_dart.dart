/* Write a Dart program that:
	1.	Creates a function totalWeight(List<double> weights) that returns the total weight of items.
	2.	Creates a function heaviestItem(List<double> weights) that returns the heaviest item.
	3.	Creates a function weightClassification(List<double> weights) that returns a Map<String, int> showing how many items fall into each weight class:
	◦	Light: 0–1.0 kg
	◦	Medium: 1.1–3.0 kg
	◦	Heavy: 3.1–5.0 kg
	◦	Very Heavy: Above 5.0 kg
	4.	In main():
	◦	Create a list of item weights: [0.5, 1.2, 4.5, 2.8, 0.9, 5.3, 3.0, 6.5].
	◦	Print the total weight.
	◦	Print the heaviest item.
	◦	Print the weight classification.*/

void main() {
  List<double> weights = [0.5, 1.2, 4.5, 2.8, 0.9, 5.3, 3.0, 6.5];
  print("The total weight of the items: ${totalWeight(weights)}kg");
  print("The heaviest item on the list is: ${heaviestItem(weights)}kg");
  print(
    "The classification of the weight of the items on the list is: ${weightClassification(weights)}",
  );
}

double totalWeight(List<double> weights) {
  var total = 0.0;
  for (double weight in weights) {
    total = total + weight;
  }
  return total;
}

double heaviestItem(List<double> weights) {
  double heaviest = 0.0;
  for (double weight in weights) {
    if (heaviest < weight) {
      heaviest = weight;
    }
  }
  return heaviest;
}

Map<String, int> weightClassification(List<double> weights) {
  Map<String, int> classification = {
    "Light": 0,
    "Medium": 0,
    "Heavy": 0,
    "Very Heavy": 0,
  };
  for (double weight in weights) {
    switch (weight) {
      case <= 1.0:
        classification["Light"] = classification["Light"]! + 1;
      case <= 3.0:
        classification["Medium"] = classification["Medium"]! + 1;
      case <= 5.0:
        classification["Heavy"] = classification["Heavy"]! + 1;
      default:
        classification["Very Heavy"] = classification["Very Heavy"]! + 1;
    }
  }
  return classification;
}
