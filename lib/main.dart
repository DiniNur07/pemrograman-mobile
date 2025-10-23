import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Desain Widget Kombinasi'),
          backgroundColor: Colors.blueAccent,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: ProfileCard(),
        ),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            blurRadius: 5,
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          // === Image ===
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Image.network(
              'https://i.pravatar.cc/100',
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 16),

          // === Column Text and Button ===
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'John Doe',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Mobile Developer | Flutter Enthusiast',
                  style: TextStyle(color: Colors.black54, fontSize: 14),
                ),

                const SizedBox(height: 10),

                // Row BUTTON + ICON
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Follow'),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.message, color: Colors.blue),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
