import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key, required this.username, required this.password});

  final String username;
  final String password;

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar(
        title: Text('Home Page', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold) ,),
        centerTitle: true,
        backgroundColor:  Colors.deepPurple ,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('username: $username'),
            Text( 'password: $password'),
            SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                minimumSize: Size.fromHeight(50),
              ),
              onPressed:() {
              Navigator.pop(context);
            }, child: const Text('back to login page', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold), 
            ),
            ),],
        ),
        ),
    );
}
}