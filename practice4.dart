/*In main(): 
Add at least 5 books to the library.
Let the user interact via console input with a menu:

4. 
5. Exit
* Ensure you don't use built-in collections functions
(6 Points)
*/
import 'dart:io';

void main() {
  Library library = Library();

  library.addBook(
    Book(title: "Pride and Prejudice", author: "Jane Austen", year: 1813),
  );
  library.addBook(
    Book(title: "The Great Gatsby", author: "F. Scott Fitzgerald", year: 1925),
  );
  library.addBook(Book(title: "Beloved", author: "Toni Morrison", year: 1987));
  library.addBook(
    Book(title: "Americanah", author: "Chimamanda Ngozi Adichie", year: 2013),
  );
  library.addBook(
    Book(title: "The Catcher in the Rye", author: "J.D. Salinger", year: 1951),
  );

  // Welcome
  print("Hi there! Welcome to my library console");

  // List of available books in the library
  print("\nHere is a list of available books:");
  for (var book in library.listAvailableBooks()) {
    print(book);
  }

  // Search book by title
  print("Enter a keyword to search for a book");
  String? keyword = stdin.readLineSync();
  if (keyword != null && keyword.isNotEmpty) {
    for (var book in library.listAvailableBooks()) {
      library.searchByTitle(keyword);
      print(book);
    }
  }

  // Borrow a book
  print("Please enter the title of the book you want to borrow");
  String? borrowTitle = stdin.readLineSync();
  if (borrowTitle != null && borrowTitle.isNotEmpty) {
    for (var book in library.listAvailableBooks()) {
      if (borrowTitle == book.title && book.isBorrowed == false) {}
    }
  }

  // Return a book

  // Exit
  // print("Thank you for using the library console");
}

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
    if (isBorrowed = true) {
      throw Exception("This book: $title is not availabe to be borrowed");
    }
  }

  // A method returnBook() that sets isBorrowed to false.
  void returnBook() {
    isBorrowed = false;
    print("You have successfully returned the book:$title");
  }

  // i do not understand this part of the code but i kept getting instance of book when i try to print book and chat gpt said to add this to my book class
  @override
  String toString() {
    return "$title by $author in $year";
  }
}

// Library class
class Library {
  List<Book> books = [];

  // A method addBook(Book book) to add a new book.
  void addBook(Book book) {
    books.add(book);
  }

  // A method searchByTitle(String keyword) that returns a list of books containing the keyword in their title (case insensitive).
  List searchByTitle(String? keyword) {
    List<Book> searchResult = [];
    for (var book in books) {
      if (book.title.toLowerCase().contains(keyword!.toLowerCase())) {
        searchResult.add(book);
      }
    }
    return searchResult;
  }

  // A method listAvailableBooks() that returns all books not borrowed.
  List listAvailableBooks() {
    List<Book> availableBooks = [];
    for (var book in books) {
      if (book.isBorrowed == false) {
        availableBooks.add(book);
      }
    }
    return availableBooks;
  }
}
