import 'package:flutter/material.dart';

import 'list_book.dart';
import 'form_book.dart';

class NavbarPage extends StatefulWidget {
  const NavbarPage({super.key});

  @override
  State<NavbarPage> createState() => _NavbarPageState();
}

class _NavbarPageState extends State<NavbarPage> {
  int currentIndex = 0;

  final pages = [ListBookPage(), FormBookPage(), AboutPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        selectedItemColor: Colors.deepPurple,

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),

            label: "Library",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add"),

          BottomNavigationBarItem(icon: Icon(Icons.info), label: "About"),
        ],
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About")),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "Book Library ",

              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            Text(
              "Aplikasi pencatatan buku digital yang dibuat menggunakan Flutter dan SQLite.",
            ),

            SizedBox(height: 20),

            Text("Fitur:"),

            Text("• CRUD Buku"),

            Text("• Penyimpanan SQLite"),

            Text("• Cover Buku"),

            Text("• Detail Buku"),
          ],
        ),
      ),
    );
  }
}
