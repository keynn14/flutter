import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar(
        title: const Text('Welcome toPage 2', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold) ,),
        centerTitle: true,
        backgroundColor:  Colors.deepPurple ,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('This is Page 2', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
            SizedBox(height: 15),],
        ),
        ),
    );
  }
}