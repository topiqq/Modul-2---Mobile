import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row and Column',
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakFavorite(Colors.blue, "Favorite 1", Colors.blue),
                  SizedBox(width: 20),
                  KotakFavorite(Colors.green, "Favorite 2", Colors.green),
                ],
              ),
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakFavorite(Colors.yellow, "Favorite 3", Colors.yellow),
                  SizedBox(width: 20),
                  KotakFavorite(Colors.indigo, "Favorite 4", Colors.indigo),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KotakFavorite extends StatelessWidget {
  final Color warnaKotak;
  final String text;
  final Color warnaText;

  KotakFavorite(this.warnaKotak, this.text, this.warnaText);

  @override
  Widget build(BuildContext context) {
    return Column(
      children:[
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: warnaKotak,
            border: Border.all(color: Colors.black, width:3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.favorite,
            color: Colors.red,
            size: 40,
          ),
        ),
        SizedBox(height: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: warnaText,
          ),
        ),
      ],
    );
  }
}
