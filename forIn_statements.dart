// Create a list of names and use FOR IN to print their names in uppercases

void main() {
  List<String> names = ['Jennifer', 'Distinct', 'Serenity', 'Victoria', 'Rita'];
  for (var name in names) {
    print(name.toUpperCase());
  }
}
