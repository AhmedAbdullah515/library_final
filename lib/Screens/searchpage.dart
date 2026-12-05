import 'package:flutter/material.dart';
import 'package:library_final/Providers/bookprovider.dart';
import 'package:library_final/Widgets/bookitem.dart';
import 'package:provider/provider.dart';

class Searchpage extends StatelessWidget {
  Searchpage({super.key});
//hhhhhhh
  @override
  Widget build(BuildContext context) {
    String searchtitle = "";
    var providerobject = context.read<Bookprovider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),//fucken bottom
          ),
        ),
        title: Center(
          child: Text(
            "Search Page",
            style: TextStyle(
              fontSize: 30,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: .start,
        children: [
          SizedBox(height: 30),
          SizedBox(
            width: 300,
            child: TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onChanged: (value) {
                searchtitle = value;

                providerobject.BookSearch(title: searchtitle);
              },
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: Consumer<Bookprovider>(
              builder: (context, value, child) {
                final data = value.searchmodel?.books;
                if (data == null) {
                  return Center(
                    child: Text(
                      "No books found!",
                      style: TextStyle(fontSize: 30, fontWeight: .bold),
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return Bookitem(book: data[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
