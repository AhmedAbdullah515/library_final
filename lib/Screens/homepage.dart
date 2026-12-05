import 'package:flutter/material.dart';
import 'package:library_final/Providers/bookprovider.dart';
import 'package:library_final/Screens/detailspage.dart';
import 'package:library_final/Screens/searchpage.dart';
import 'package:library_final/Widgets/bookitem.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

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
        title: Center(
          child: Text(
            "Book Shop",
            style: TextStyle(
              fontSize: 30,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Searchpage()),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Consumer<Bookprovider>(
        builder: (context, value, child) {
          final data = value.datamodel?.books;
          if (data == null) {
            value.GetBooks();
            return Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          }
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Bookitem(
                book: data[index],
                onclick: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Detailspage(book: data[index]),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
