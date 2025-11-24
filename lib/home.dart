import 'package:flutter/material.dart';
import 'countries.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome'),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=1200',
              fit: BoxFit.cover, 
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CountriesPage()),
                );
              },
              child: Text("Let's Explore"),
            ),
          ),
        ],
      ),
    );
  }
}