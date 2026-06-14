import 'package:flutter/material.dart';

import '../database/db_helper.dart';
import '../model/book.dart';

class FormBookPage extends StatefulWidget {
  final Book? book;

  const FormBookPage({super.key, this.book});

  @override
  State<FormBookPage> createState() => _FormBookPageState();
}

class _FormBookPageState extends State<FormBookPage> {
  final titleController = TextEditingController();

  final authorController = TextEditingController();

  final synopsisController = TextEditingController();

  final imageController = TextEditingController();

  final publisherController = TextEditingController();

  final languageController = TextEditingController();

  final yearController = TextEditingController();

  final pagesController = TextEditingController();

  DBHelper dbHelper = DBHelper();

  bool isEdit = false;

  double selectedRating = 4;

  String selectedStatus = "Published";

  String selectedGenre = "";

  List<String> genres = [
    "Fantasy",
    "Action",
    "Programming",
    "Novel",
    "Finance",
    "Education",
    "Mystery",
  ];

  @override
  void initState() {
    super.initState();

    if (widget.book != null) {
      isEdit = true;

      titleController.text = widget.book!.title;

      authorController.text = widget.book!.author;

      synopsisController.text = widget.book!.synopsis;

      imageController.text = widget.book!.image;

      publisherController.text = widget.book!.publisher;

      languageController.text = widget.book!.language;

      yearController.text = widget.book!.year.toString();

      pagesController.text = widget.book!.pages.toString();

      selectedStatus = widget.book!.status;

      selectedGenre = widget.book!.genre;

      selectedRating = widget.book!.rating;

      if (!genres.contains(selectedGenre)) {
        genres.add(selectedGenre);
      }
    }

    imageController.addListener(() {
      setState(() {});
    });
  }

  Widget field(
    String hint,
    TextEditingController c, {
    int lines = 1,

    TextInputType type = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: TextField(
        controller: c,

        maxLines: lines,

        keyboardType: type,

        decoration: InputDecoration(
          labelText: hint,

          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }

  Widget genreInput() {
    return Row(
      children: [
        Expanded(
          child: DropdownMenu<String>(
            enableSearch: true,

            enableFilter: true,

            initialSelection: selectedGenre.isEmpty ? null : selectedGenre,

            label: const Text("Genre"),

            dropdownMenuEntries: genres
                .map((e) => DropdownMenuEntry(value: e, label: e))
                .toList(),

            onSelected: (value) {
              setState(() {
                selectedGenre = value ?? "";
              });
            },
          ),
        ),

        IconButton(icon: const Icon(Icons.add), onPressed: addGenre),
      ],
    );
  }

  void addGenre() {
    TextEditingController c = TextEditingController();

    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        title: const Text("Tambah Genre"),

        content: TextField(
          controller: c,

          decoration: const InputDecoration(hintText: "Masukkan genre"),
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },

            child: const Text("Batal"),
          ),

          ElevatedButton(
            onPressed: () {
              if (c.text.trim().isNotEmpty) {
                setState(() {
                  genres.add(c.text.trim());

                  selectedGenre = c.text.trim();
                });
              }

              Navigator.pop(context);
            },

            child: const Text("Tambah"),
          ),
        ],
      ),
    );
  }

  Widget statusDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: DropdownButtonFormField(
        value: selectedStatus,

        items: [
          "Published",

          "Ongoing",

          "Completed",
        ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),

        onChanged: (value) {
          setState(() {
            selectedStatus = value!;
          });
        },

        decoration: const InputDecoration(
          labelText: "Status",

          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget ratingWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: List.generate(5, (index) {
        return IconButton(
          icon: Icon(
            index < selectedRating ? Icons.star : Icons.star_border,

            color: Colors.amber,

            size: 35,
          ),

          onPressed: () {
            setState(() {
              selectedRating = (index + 1).toDouble();
            });
          },
        );
      }),
    );
  }

  void saveBook() async {
    Book book = Book(
      id: isEdit ? widget.book!.id : null,

      title: titleController.text,

      author: authorController.text,

      genre: selectedGenre,

      synopsis: synopsisController.text,

      image: imageController.text,

      publisher: publisherController.text,

      language: languageController.text,

      status: selectedStatus,

      year: int.tryParse(yearController.text) ?? 0,

      pages: int.tryParse(pagesController.text) ?? 0,

      rating: selectedRating,
    );

    if (isEdit) {
      await dbHelper.updateBook(book);
    } else {
      await dbHelper.insertBook(book);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? "Edit Buku" : "Tambah Buku")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            if (imageController.text.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),

                child: Image.network(
                  imageController.text,

                  height: 220,

                  errorBuilder: (_, __, ___) => const SizedBox(),
                ),
              ),

            const SizedBox(height: 20),

            field("Judul Buku", titleController),

            field("Author", authorController),

            genreInput(),

            field("Synopsis", synopsisController, lines: 5),

            field("Image URL", imageController),

            field("Publisher", publisherController),

            field("Language", languageController),

            statusDropdown(),

            field("Year", yearController, type: TextInputType.number),

            field("Pages", pagesController, type: TextInputType.number),

            ratingWidget(),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: saveBook,

                child: Text(isEdit ? "UPDATE" : "SIMPAN"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
