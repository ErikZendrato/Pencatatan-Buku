import 'package:flutter/material.dart';

import '../model/book.dart';
import 'form_book.dart';

class DetailBookPage extends StatelessWidget {
  final Book book;

  DetailBookPage({required this.book});

  Widget chip(String title, String value) {
    return Chip(label: Text("$title : $value"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(book.title),

        actions: [
          IconButton(
            icon: Icon(Icons.edit),

            onPressed: () async {
              await Navigator.push(
                context,

                MaterialPageRoute(builder: (_) => FormBookPage(book: book)),
              );

              Navigator.pop(context);
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Image.network(
              book.image,

              height: 350,

              width: double.infinity,

              fit: BoxFit.cover,
            ),

            Padding(
              padding: EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    book.title,

                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  Text(
                    book.author,

                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),

                  SizedBox(height: 20),

                  Wrap(
                    spacing: 10,

                    children: [
                      chip("Genre", book.genre),

                      chip("Year", book.year.toString()),

                      chip("Pages", book.pages.toString()),

                      chip("Rating", book.rating.toString()),
                    ],
                  ),

                  SizedBox(height: 20),

                  Text("Publisher : ${book.publisher}"),

                  SizedBox(height: 10),

                  Text("Language : ${book.language}"),

                  SizedBox(height: 10),

                  Text("Status : ${book.status}"),

                  SizedBox(height: 25),

                  Text(
                    "Synopsis",

                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  Text(
                    book.synopsis,

                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
