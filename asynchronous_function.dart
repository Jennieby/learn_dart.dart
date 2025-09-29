void main() {
  print("Hello my name is Jennifer");
  firstResponse("Jennifer");
  print("can i get a cup of coffee");
  coffeeOrder();
  print("add a glass of water as well please");
  print("I'd also want some snacks please");
  snacksOrder();
  print("thank you for your service");
}

void firstResponse(String name) {
  print("Hi $name, what can i get you today?");
}

Future<void> coffeeOrder() async {
  print(
    "Coffee takes about a minute to make\nplease hold on while i prepare it",
  );
  await Future.delayed(Duration(seconds: 5));
  print("");
  print("coffee is ready");
  print("here's your coffee sweetie");
}

Future<void> snacksOrder() async {
  print("");
  print("snacks take a little longer than coffee \n please have your seat");
  await Future.delayed(Duration(seconds: 10));
  print("");
  print("Come grab your snacks");
}

void lastResponse({String name = "Anonymous", String order = ""}) {
  print("");
}
