/*Design a User class with:
A constructor requiring username and password.
Throw an exception if the password is shorter than 6 characters.
In main(), attempt to create multiple User objects and handle exceptions gracefully.*/

void main() {
  try {
    var user1 = User(username: "Jennifer", password: "password");
    print("FIRST USER SUCCESSFULLY CREATED");
    print("Username: ${user1.username}");
    print("Password: ${user1.password}");
  } catch (e) {
    print(e);
  }

  try {
    var user2 = User(username: "Angela", password: "hello");
    print("SECOND USER SUCCESSFULLY CREATED");
    print("Username: ${user2.username}");
    print("Password: ${user2.password}");
  } catch (e) {
    print(e);
  }

  try {
    var user3 = User(username: "Harry", password: "12345678");
    print("THIRD USER SUCCESSFULLY CREATED");
    print("Username: ${user3.username}");
    print("Password: ${user3.password}");
  } catch (e) {
    print(e);
  }
}

class User {
  String username;
  String password;

  User({required this.username, required this.password}) {
    if (password.length < 6) {
      throw Exception(
        "Password too short, try again. \nPassword must be at least 6 characters",
      );
    }
  }

  // void main() {
  //var user1 = User(username: "Jennifer", password: "password");
  // print(user1.username);
  //print(user1.PasswordCheck());
  //var user2 = User(username: "Angela", password: "hello");
  //print(user2.username);
  //try {
  //print(user2.PasswordCheck());
  // }
  //catch (e) {
  // print(e);
  // }
  //}
  // class User {
  // String username;
  // String password;
  // User({required this.username, required this.password});
  // String PasswordCheck() {
  // if (password.length < 6) {
  // throw Exception( "Password too short. \n Password must be up to 6 characters",
  // );
  // } else { return password;
  // }
  // }
  // }
}
