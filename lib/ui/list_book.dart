import 'package:flutter/material.dart';

import '../database/db_helper.dart';
import '../model/book.dart';

import 'detail_book.dart';
import 'form_book.dart';

class ListBookPage extends StatefulWidget {
  const ListBookPage({super.key});

  @override
  State<ListBookPage> createState() => _ListBookPageState();
}

class _ListBookPageState extends State<ListBookPage> {
  final DBHelper dbHelper = DBHelper();

  List<Book> books = [];

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  void loadBooks() async {
    books = await dbHelper.getBooks();

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> deleteBook(int id) async {
    await dbHelper.deleteBook(id);

    loadBooks();
  }

  Future<void> showDeleteDialog(Book book) async {
    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        title: const Text("Hapus Buku"),

        content: Text("Yakin ingin menghapus '${book.title}' ?"),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },

            child: const Text("Batal"),
          ),

          ElevatedButton(
            onPressed: () async {
              await deleteBook(book.id!);

              if (mounted) {
                Navigator.pop(context);
              }
            },

            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }

  Widget buildRating(double rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating.round() ? Icons.star : Icons.star_border,

          color: Colors.amber,

          size: 18,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Book Library"), centerTitle: true),

      body: books.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Icon(Icons.menu_book, size: 80, color: Colors.grey),

                  SizedBox(height: 15),

                  Text("Belum ada buku", style: TextStyle(fontSize: 18)),

                  SizedBox(height: 8),

                  Text(
                    "Tekan tombol + untuk menambah",

                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: books.length,

              itemBuilder: (context, index) {
                Book book = books[index];

                return Container(
                  margin: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.grey[900],

                    borderRadius: BorderRadius.circular(20),

                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 10),
                    ],
                  ),

                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),

                    onTap: () async {
                      await Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => DetailBookPage(book: book),
                        ),
                      );

                      loadBooks();
                    },

                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),

                            bottomLeft: Radius.circular(20),
                          ),

                          child: Image.network(
                            book.image,

                            height: 200,

                            width: 130,

                            fit: BoxFit.cover,

                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 200,

                                width: 130,

                                color: Colors.black,

                                child: const Icon(
                                  Icons.image_not_supported,

                                  color: Colors.white,
                                ),
                              );
                            },
                          ),
                        ),

                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(15),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  book.title,

                                  maxLines: 2,

                                  overflow: TextOverflow.ellipsis,

                                  style: const TextStyle(
                                    fontSize: 22,

                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  book.author,

                                  style: TextStyle(color: Colors.grey[400]),
                                ),

                                const SizedBox(height: 10),

                                Chip(
                                  label: Text(book.genre),

                                  backgroundColor: Colors.deepPurple,
                                ),

                                const SizedBox(height: 10),

                                buildRating(book.rating),

                                const SizedBox(height: 10),

                                Text(
                                  "${book.pages} halaman",

                                  style: TextStyle(color: Colors.grey[400]),
                                ),

                                Align(
                                  alignment: Alignment.centerRight,

                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.delete,

                                      color: Colors.red,
                                    ),

                                    onPressed: () {
                                      showDeleteDialog(book);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),

        label: const Text("Tambah"),

        onPressed: () async {
          await Navigator.push(
            context,

            MaterialPageRoute(builder: (_) => FormBookPage()),
          );

          loadBooks();
        },
      ),
    );
  }
}
