void main(List<String> args) {
  var Book1 = Book();
  Book1.title = "Aku Langit";
  Book1.author = "Grivine";
  Book1.year = 2026;

  var Book2 = Book();
  Book2.title = "Langitku";
  Book2.author = "Filbert";
  Book2.year = 2027;
  Book2.borrowBook;

  var Book3 = Book();
  Book3.title = "My Sky";
  Book3.author = "Grivine Filbert";
  Book3.year = 2099;

  var perpuswd = Library();
  perpuswd.addBook(Book1);
  perpuswd.addBook(Book2);
  perpuswd.addBook(Book3);

  perpuswd.displayBooks();
  perpuswd.borrowBook('My Sky');
  perpuswd.displayBooks();
}

class Book {
  String? title;
  String? author;
  int? year;
  bool? isBorrowed = false;

  borrowBook() {
    if (isBorrowed = true) {
      print("$title sudah dipinjam!");
    } else {
      isBorrowed = true;
      print('$title berhasil dipinjam!');
    }
  }
}

class Library {
  List<Book> books = [];
  
  addBook(Book inputbook) {
    books.add(inputbook);
  }

  displayBooks() {
    for (var element in books) {
      print('${element.title} | ${element.author} | ${element.year} | ${element.isBorrowed == true ? 'Buku dimpinjam' : 'Tersedia'}');
    }
  }

  borrowBook(String title) {
    for (var element in books) {
      if (element.title == title) {
        element.borrowBook();
      }
    }
  }
}

