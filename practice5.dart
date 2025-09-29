/*You are to build a simple console app in Dart to manage books in a library.Requirements:



Create a Library class with: 
A List<Book> to hold books.
A method addBook(Book book) to add a new book.
A method searchByTitle(String keyword) that returns a list of books containing the keyword in their title (case insensitive).
A method listAvailableBooks() that returns all books not borrowed.
In main(): 
Add at least 5 books to the library.
Let the user interact via console input with a menu:
1. List available books
2. Search book by title
3. Borrow a book
4. Return a book
5. Exit
* Ensure you don't use built-in collections functions
*/
// Book class
class Book {
  String title;
  String author;
  int year;
  bool isBorrowed;
  // A constructor to initialize the feilds with isborrowed set to a default false
  Book({
    required this.author,
    required this.title,
    required this.year,
    this.isBorrowed = false,
  });
  // A method borrowBook() that sets isBorrowed to true, but should throw an exception if the book is already borrowed.
  void borrowBook() {
    if (isBorrowed == false) {
      print("here! you have successfully borrowed $title");
    } else {
      throw Exception(
        "The book: $title you want is not available to be borrowed",
      );
    }

    isBorrowed = true;
  }
  // A method returnBook() that sets isBorrowed to false.

  void returnBook() {
    if (isBorrowed == true) {
      print("You have successfully returned the book: $title");
    }
    isBorrowed = false;
  }
}


