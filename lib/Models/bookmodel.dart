class BookModel {
  final int id;
  final String imageurl;//fuckdadad
  final num price;
  final String title;
  final String author;
  final String description;
  final num rate;

  BookModel
  ({
    required this.id,
    required this.imageurl,
    required this.price,
    required this.title,
    required this.author,
    required this.description,
    required this.rate,
  });
}

class Books {
  List<BookModel> books;
  Books({required this.books});
  factory Books.fromjson(List json) {
    final templist = json
        .map<BookModel>(
          (book) => BookModel(
            id: book["id"],
            imageurl: book["imageUrl"]??"",
            price: book["price"]??0,
            title: book["title"]??"",
            author: book["author"]??"",
            description: book["description"]??"",
            rate: book["rate"]??0,
          ),
        )
        .toList();
    return Books(books: templist);
  }
}
