import 'package:flutter/material.dart';
import 'package:lab_act2/Hotdog.dart';

void main() {
  runApp(const Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyApp',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(primarySwatch: Colors.cyan),
    home: Hatdog(),);
  }
}