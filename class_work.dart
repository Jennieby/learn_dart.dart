import 'dart:math';
// You are required to print a message
// Eg "User102 has a score of 50"
// for each user id coming from the fetchUserIds function
// I HAVE. NO IDEA WHAT HAPPENED HERE

void main() async {
  
}

// // The only function you are to work on
// Future<void> printSummaries() async {
//   // fetch the user IDs (async)
//   List<int> userIds = await fetchUserIds();

//   // loop through each user ID
//   for (int id in userIds) {
//     // get username (sync)
//     String name = getUsername(id);

//     // get score (async)
//     int score = await fetchUserScore(id);

//     // print message
//     print("$name has a score of $score");
//   }
// }

// an asynchronous function which returns a list of ids
Future<List<int>> fetchUserIds() async {
  await Future.delayed(Duration(seconds: 2));

  return [101, 102, 103];
}

// A synchronous function which return user name
String getUsername(int userId) {
  return "User$userId";
}

// Async function that simulates fetching a score for a user
Future<int> fetchUserScore(int userId) async {
  await Future.delayed(Duration(milliseconds: 500));

  return Random().nextInt(100);
}
