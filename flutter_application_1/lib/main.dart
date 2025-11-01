import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab Activity 3',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.grey,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const MyHomePage(title: 'Lab Activity 3'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            
            Container(
              width: double.infinity,
              color: Colors.lightBlue,
              padding: const EdgeInsets.all(16),
              child: const Text(
                'RESTAURO - LAB ACTIVITY 3',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 20),

            
            const ProfileImage(),

            const SizedBox(height: 20),

            
            const Text(
              'KANE JOHN O. RESTAURO',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 20),

            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: const [
                    Text(
                      '150',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text('Following'),
                  ],
                ),
                const SizedBox(width: 40),
                Column(
                  children: const [
                    Text(
                      '150',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text('Followers'),
                  ],
                ),
                const SizedBox(width: 40),
                Column(
                  children: const [
                    Text(
                      '150',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text('Likes'),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Hi, my name is Kane John O. Restauro, and I am a student of the University of Mindanao. '
                'I love playing sports and hanging out with my friends. '
                'I usually spend my weekends exploring new places and trying out different cuisines. '
                'I am passionate about learning new things and constantly improving myself.',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 14, height: 1.4),
              ),
            ),

            const SizedBox(height: 30),

            
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 12),
              ),
              child: const Text('ADD BIO'),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}


class ProfileImage extends StatelessWidget {
  const ProfileImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          image: AssetImage('assets/images/profile.jpg'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
