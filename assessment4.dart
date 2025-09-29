/*1.You are to build a simple console app in Dart to manage books in a library.Requirements:


In main(): 
Add at least 5 books to the library.
Let the user interact via console input with a menu:
1. List available books
2. Search book by title
3. Borrow a book
4. Return a book
5. Exit
* Ensure you don't use built-in collections functions*/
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

  // Entry

  print("Welcome to the Library!");

  // Available books
  print("Available Books");
  for (var book in library.listAvailableBooks()) {
    print("${book.title} by ${book.author} in ${book.year}");
  }

  // Search book by title
  print("Enter a keyword to search for a book");
  String? keyword = stdin.readLineSync();
  if (keyword != null && keyword.isNotEmpty) {
    var result = library.searchByTitle(keyword);
    if (result.isEmpty) {
      print("Book Not Found");
    } else {
      for (var book in result) {
        print("${book.title} by ${book.author} in ${book.year}");
      }
    }
  }

  // Borrow a book
  print("Enter the title of the book you want to borrow");
  String? title = stdin.readLineSync();
  if (title != null && title.isNotEmpty) {
    var bookToBorrow;
    for (var book in library.books) {
      if (book.title.toLowerCase() == title.toLowerCase()) {
        bookToBorrow = book;
        break;
      }
    }
    if (bookToBorrow != null) {
      try {
        bookToBorrow.borrowBook();
      } catch (e) {
        print(e);
      }
    } else {
      print("Book Not Found");
    }
  }

  // Return a book
  print("Enter the title of the book you want to return");
  String? returnTitle = stdin.readLineSync();
  if (returnTitle != null && returnTitle.isNotEmpty) {
    var bookToReturn;
    for (var book in library.books) {
      if (book.title.toLowerCase() == returnTitle.toLowerCase()) {
        bookToReturn = book;
        break;
      }
    }
    if (bookToReturn != null) {
      if (bookToReturn.isBorrowed) {
        bookToReturn.returnBook();
      } else {
        print("The book was not borrowed");
      }
    } else {
      print("book not found");
    }
  }

  // Exit the library
  print("Thank you for using the library!");
}

/* 
Create a Book class with the following: 
Fields: title (String), author (String), year (int), isBorrowed (bool, default false).
A constructor to initialize a book.
A method borrowBook() that sets isBorrowed to true, but should throw an exception if the book is already borrowed.
A method returnBook() that sets isBorrowed to false.*/

class Book {
  String title;
  String author;
  int year;
  bool isBorrowed;

  Book({
    required this.title,
    required this.author,
    required this.year,
    this.isBorrowed = false,
  });

  void borrowBook() {
    if (isBorrowed) {
      throw Exception("The book: $title is already borrowed");
    }
    isBorrowed = true;
    print("you have borrowed the book: $title");
  }

  void returnBook() {
    isBorrowed = false;
    print("You have returned the book: $title");
  }
}

/*Create a Library class with: 
A List<Book> to hold books.
A method addBook(Book book) to add a new book.
A method searchByTitle(String keyword) that returns a list of books containing the keyword in their title (case insensitive).
A method listAvailableBooks() that returns all books not borrowed.*/

class Library {
  List<Book> books = [];

  // Method to add book to the library
  void addBook(Book book) {
    books.add(book);
    print("You have added ${book.title} to the library");
  }

  // Method to search book by title
  List searchByTitle(String keyword) {
    var result = [];
    for (var book in books) {
      if (book.title.toLowerCase().contains(keyword.toLowerCase())) {
        result.add(book);
      }
    }

    return result;
  }

  // A method listAvailableBooks() that returns all books not borrowed
  List listAvailableBooks() {
    var availableBooks = [];
    for (var book in books) {
      if (!book.isBorrowed) {
        availableBooks.add(book);
      }
    }

    return availableBooks;
  }
}
