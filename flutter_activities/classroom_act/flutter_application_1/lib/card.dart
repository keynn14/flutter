import 'package:flutter/material.dart';

class card extends StatelessWidget {
  const card({super.key});

  buildcolum() => Column(
    children: [Image.asset('assets/nike.png'), const SizedBox(height: 20)],
  );

  buildRowProductInfo() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: const [
      Row(
        children: [
          Text(
            'Product Name: ',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            'Nike Air',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
          ),
        ],
      ),
      Row(
        children: [
          Text(
            'Price: ',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            '\$500',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
          ),
        ],
      ),
    ],
  );

  buildDescriptionLabel() => const Align(
    alignment: Alignment.centerLeft,
    child: Text(
      'Description:',
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
  );

  buildDescriptionText() => const Align(
    alignment: Alignment.centerLeft,
    child: Text(
      textAlign: TextAlign.justify,
      'The Nike Air is a popular sneaker known for its comfort and style. It features a sleek design and advanced cushioning technology, making it perfect for both casual wear and athletic activities.',
      style: TextStyle(fontSize: 14),
    ),
  );

  buildRatingLabel(int rating, int numreviews) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: [
          Text(
            'Rating:   ',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          for (int i = 1; i <= rating; i++)
            const Icon(Icons.star, color: Colors.amber),
          for (int i = 1; i <= (5 - rating); i++)
            const Icon(Icons.star, color: Color.fromARGB(255, 135, 135, 135), size: 25),
          const SizedBox(width: 10),
        ],
      ),
      Row(
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 46, 48, 49),
              foregroundColor: Colors.white,
            ),
            onPressed: () {},
            child: Text('Add to Cart'),
          ),
        ],
      ),
    ],
  );

  buildrowtabs() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      buildRowProductInfo(),
      const SizedBox(height: 20),
      buildDescriptionLabel(),
      const SizedBox(height: 10),
      buildDescriptionText(),
      const SizedBox(height: 30),
      buildRatingLabel(3, 5),
      const SizedBox(height: 10),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [buildcolum(), const SizedBox(height: 30), buildrowtabs()],
        ),
      ),
    );
  }
}
