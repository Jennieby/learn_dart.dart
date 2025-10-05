import 'dart:io';

void main() {
  Library library = Library();
  // adding books to the library
  library.addBook(
    Book(title: "Pride and Prejudice", author: "Jane Austen", year: 1813),
  );
  library.addBook(
    Book(title: "The love hypothesis", author: "Jennifer Ayeh", year: 2016),
  );
  library.addBook(Book(title: "Beloved", author: "Toni Morrison", year: 1987));
  library.addBook(
    Book(title: "Americanah", author: "Chimamanda Ngozi Adichie", year: 2013),
  );
  library.addBook(
    Book(title: "The Catcher in the Rye", author: "J.D. Salinger", year: 1951),
  );
  library.addBook(
    Book(title: "Indeed war is a miracle", author: "George Orwell", year: 1949),
  );
  library.addBook(
    Book(title: "To Kill a Mockingbird", author: "Harper Lee", year: 1960),
  );
  library.addBook(
    Book(title: "The Great Gatsby", author: "F. Scott Fitzgerald", year: 1925),
  );
  library.addBook(
    Book(
      title: 'The Hitchhiker\'s guide to the galaxy',
      author: 'Doughlas Adams',
      year: 1979,
    ),
  );
  library.addBook(
    Book(title: 'The Lord of the Rings', author: 'J.R.R. Tolkien', year: 1954),
  );

  // Welcome message
  print(
    "Welcome to my library console. \nPlease select an input from the menu",
  );

  while (true) {
    // Menu
    print(
      "Menu: \n 1. List available books\n 2. Search book by title \n 3. Borrow a book \n 4. Return a book \n 5. Exit",
    );

    // Accept user input
    String? menuSelection = stdin.readLineSync();

    if (menuSelection != null && menuSelection.isNotEmpty) {
      switch (menuSelection.toLowerCase()) {
        case "1":
        case "list available books":
          print("Here are the list of available books in the Library");
          for (var items in library.listAvailableBooks()) {
            print(items);
          }
          break;
        case "2":
        case "Search book by title":
          print("Enter a keyword from the title of the book");
          String? keyword = stdin.readLineSync();
          if (keyword != null && keyword.isNotEmpty) {
            for (var items in library.searchByTitle(keyword)) print(items);
          } else {
            print("invalid keyword");
          }
          continue;
        case "3":
        case "Borrow a book":
          print("Enter the title of the book you want to borrow");
          String? bookToBorrow = stdin.readLineSync();
          if (bookToBorrow != null && bookToBorrow.isNotEmpty) {
            for (var book in library.books) {
              if (book.title.toLowerCase() == bookToBorrow.toLowerCase() &&
                  book.isBorrowed == false) {book.borrowBook();
                print("You have successfully borrowed the book: $book");
              } else if (book.title == bookToBorrow && book.isBorrowed!=false) {
                print("This book $book is not available to be borrowed");
              }
              
            }
          }

        case "5":
        case "exit":
          return;
        default:
          print("invalid selection");
      }
    } else {
      print("Invalid input, try again");
      continue;
    }
  }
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

  @override
  String toString() {
    return "$title by $author in $year";
  }

  // A method borrowBook() that sets isBorrowed to true, but should throw an exception if the book is already borrowed.
  void borrowBook() {
    if (isBorrowed == false) {
      print("You have successfully borrowed the book: $title");
      isBorrowed = true;
      print("Recorded");
    } else {
      throw Exception("This book is already borrwed");
    }
  }

  // A method returnBook() that sets isBorrowed to false
  void returnBook() {
    if (isBorrowed == true) {
      print("You have successfully returned the book: $title");
      isBorrowed = false;
    } else {
      throw Exception("This book wasn't borrowed");
    }
  }
}

class Library {
  // List<Book> to hold books
  List<Book> books = [];

  // A method addBook(Book book) to add a new book
  void addBook(Book book) {
    books.add(book);
  }

  // A method searchByTitle(String keyword) that returns a list of books containing the keyword in their title (case insensitive)
  List searchByTitle(String keyword) {
    List searchResult = [];
    for (var book in books) {
      if (book.title.toLowerCase().contains(keyword.toLowerCase())) {
        searchResult.add(book);
      }
    }
    return searchResult;
  }

  // A method listAvailableBooks() that returns all books not borrowed
  List listAvailableBooks() {
    List availableBooks = [];
    for (var book in books) {
      if (!book.isBorrowed) {
        availableBooks.add(book);
      }
    }
    return availableBooks;
  }
}
