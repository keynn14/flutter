import 'package:flutter/material.dart';
import 'package:flutter_application_1/card.dart';

void main() {
  runApp(const Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nike',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(primarySwatch: Colors.cyan),
    home: card(),);
  }
}