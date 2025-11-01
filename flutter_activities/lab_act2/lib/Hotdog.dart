import 'package:flutter/material.dart';

class Hatdog extends StatelessWidget {
  const Hatdog({super.key});

  final String description = 
              'A hot dog is a cooked sausage, often a grilled or steamed frankfurter, served in a partially sliced bun. It is a processed meat product made from minced and seasoned meat, typically pork, beef, chicken, or turkey.';

  buildcolum() => Column(
   children: [
    Image.asset('assets/hotdog.png',),
    const SizedBox(
      height: 20),
    const Text(
      'HotDog With buns',
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    ),
    const SizedBox(height: 10),
    Container(
      margin: const EdgeInsets.all(15),
      child: Text(  
        description,
        textAlign: TextAlign.justify,
        style: TextStyle(fontSize: 16,),
      ),
    )
   ], 
  );


  buildStar(int rating, int numreviews) => Row (
    mainAxisAlignment: MainAxisAlignment.center,
    children: [ 
      for (int i = 1; i <= rating; i++) 
        const Icon(Icons.star, color: Colors.amber,),
        for (int i = 1; i <= (5 - rating); i++)
      const Icon(Icons.star_border, size: 30,),
      const SizedBox(width: 10),
      Text(
        '$numreviews Reviews',
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    ],
  );

  buildIconTab(iconval,title,time) => Column(
    mainAxisAlignment: MainAxisAlignment.center ,
    children: [
      Icon(iconval, color: Colors.cyan, size: 40,),
      const SizedBox (height: 10),
      Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),),
        const SizedBox (height: 10),
        Text(time,style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),)
    ],
  );

      buildrowtabs() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildIconTab(Icons.kitchen, 'PREP:', '5 min'),
          const SizedBox(width: 15),
          buildIconTab(Icons.timer, 'COOK:', '10 min'),
          const SizedBox(width: 15),
          buildIconTab(Icons.food_bank, 'FOOD:', '20 mins'),
        ],
      );


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hatdog with Buns',
        style: TextStyle(
          fontWeight: FontWeight.bold,
         color:  Colors.black,
        ),
        ),
        backgroundColor: Colors.cyanAccent,
        centerTitle: true,
      ),
      body: Center(
        child: ListView(
          children: [
            buildcolum(),
            buildStar(7, 50),
            const SizedBox(height: 30),
            buildrowtabs(),
          ],
        ),
      ),
    );
  }
}