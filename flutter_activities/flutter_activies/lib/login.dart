import 'package:flutter/material.dart';
import 'package:flutter_activies/Home.dart';
import 'package:flutter_activies/Page2.dart';

class Login extends StatelessWidget {
  const Login({super.key});

static final TextEditingController usernamecontroller = TextEditingController();
static final TextEditingController passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Restauro Coding Activity 3', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold) ,),
        centerTitle: true,
        backgroundColor:  Colors.deepPurple ,
      ),
      body: Container( 
        margin: const EdgeInsets.symmetric(horizontal: 15 ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usernamecontroller,
              decoration: const InputDecoration(
                border:  OutlineInputBorder(),
                hintText: 'Enter your Username',
                labelText: 'Username',
              ),
            ),
            SizedBox(height: 15,),
            TextField(
              controller: passwordcontroller,
              obscureText: true,
              decoration: const InputDecoration(
                border:  OutlineInputBorder(),
                hintText: 'Enter your Password',
                labelText: 'Password',
              ),
            ),
            SizedBox(height: 15,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed:() {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => Home(username: usernamecontroller.text, password: passwordcontroller.text,)));
            } , child: const Text('Login', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white), 
            ),
            ),
            const SizedBox(height: 15,),
            GestureDetector(onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => Page2()));
            },
            child: const Text(
              'GO TO PAGE 2'
            ),
            )  
          ],
        ),
      ),
    );
  }
}