class Book {
  int? id;

  String title;
  String author;
  String genre;
  String synopsis;
  String image;
  String publisher;
  String language;
  String status;

  int year;
  int pages;

  double rating;

  Book({
    this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.synopsis,
    required this.image,
    required this.publisher,
    required this.language,
    required this.status,
    required this.year,
    required this.pages,
    required this.rating,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'genre': genre,
      'synopsis': synopsis,
      'image': image,
      'publisher': publisher,
      'language': language,
      'status': status,
      'year': year,
      'pages': pages,
      'rating': rating,
    };
  }

  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['id'],

      title: map['title'] ?? '',

      author: map['author'] ?? '',

      genre: map['genre'] ?? '',

      synopsis: map['synopsis'] ?? '',

      image: map['image'] ?? '',

      publisher: map['publisher'] ?? '',

      language: map['language'] ?? '',

      status: map['status'] ?? '',

      year: map['year'] ?? 0,

      pages: map['pages'] ?? 0,

      rating: ((map['rating'] ?? 0) as num).toDouble(),
    );
  }
}
