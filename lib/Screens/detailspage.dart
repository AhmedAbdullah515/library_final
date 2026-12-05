import 'package:flutter/material.dart';
import 'package:library_final/Models/bookmodel.dart';
import 'package:library_final/Widgets/bookitem.dart';

class Detailspage extends StatelessWidget {
  BookModel book;
  Detailspage({required this.book, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        title: Text(
          "Details page",
          style: TextStyle(
            fontSize: 30,
            fontWeight: .bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Bookitem(book: book),
    );
  }
}
