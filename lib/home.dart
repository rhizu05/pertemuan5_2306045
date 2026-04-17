import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String name;
  final String price;
  final String imageUrl;

  const HomePage({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halaman Utama"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.network(
              imageUrl,
              width: 500,
              height: 300,
              fit: BoxFit.cover,
            ),
            Text(
              'Harga: $price',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              name,
              style: TextStyle(
                fontSize: 18,
                fontWeight: .bold,
              ),
            ),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.black,
                ),
                child: Text(
                  'Lihat Detail',
                  style: TextStyle(fontSize: 14),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/second');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
