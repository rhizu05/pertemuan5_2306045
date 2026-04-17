import 'package:flutter/material.dart';
import 'second.dart';
import 'home.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final String name = "Macbook Pro M2";
  final String price = "Rp 20.000.000";
  final String imageUrl =
      "https://picsum.photos/id/0/5000/3333";
  final String description =
      "Macbook Pro M2 adalah laptop terbaru dari Apple yang dilengkapi dengan chip M2 yang lebih cepat dan efisien. Dengan desain yang elegan dan performa yang luar biasa, Macbook Pro M2 cocok untuk para profesional kreatif dan pengguna yang membutuhkan kinerja tinggi. Laptop ini juga memiliki layar Retina yang tajam, baterai tahan lama, dan berbagai fitur canggih lainnya.";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(
          name: name,
          price: price,
          imageUrl: imageUrl,
        ),
        '/second': (context) => SecondPage(
          name: name,
          price: price,
          imageUrl: imageUrl,
          description: description,
        ),
      },
    );
  }
}
