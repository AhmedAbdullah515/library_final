import 'package:flutter/material.dart';
import 'package:library_final/Providers/bookprovider.dart';
import 'package:library_final/Screens/homepage.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => Bookprovider())],
      child: MaterialApp(home: Homepage(), debugShowCheckedModeBanner: false),
    );
  }
}
