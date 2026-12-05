import 'package:flutter/material.dart';
import 'package:library_final/Models/bookmodel.dart';

class Bookitem extends StatelessWidget {
  BookModel book;
  final VoidCallback? onclick;
  Bookitem({required this.book, this.onclick, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onclick,
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        child: ListTile(
          leading: Image.network(
            book.imageurl,
            width: 100,
            height: 700,
            fit: BoxFit.cover,

            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.broken_image, size: 200);
            },
          ),

          title: Text(
            book.title,
            style: TextStyle(
              fontSize: 30,
              fontWeight: .bold,
              color: Colors.teal,
            ),
          ),
          subtitle: Text(
            "${book.price}\$",
            style: TextStyle(
              fontSize: 20,
              fontWeight: .bold,
              color: Colors.green,
            ),
          ),
          trailing: Row(
            mainAxisSize: .min,
            children: [
              Icon(
                Icons.star,
                size: 40,
                color: const Color.fromARGB(255, 255, 179, 56),
              ),
              SizedBox(width: 4),
              Text(
                "${book.rate}",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: .bold,
                  color: Colors.teal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
