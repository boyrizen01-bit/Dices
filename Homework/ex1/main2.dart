import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// //------------------------------------------------------
// // Part-2
// //------------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text('My Hobbies')),
        body: Padding(
          padding: EdgeInsets.all(40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HobbyCard(
                title: 'Travelling', 
                icon: Icons.travel_explore, 
                color: Colors.green
              ),
              SizedBox(height: 10,),
              HobbyCard(
                title: 'Skating', 
                icon: Icons.skateboarding, 
                color: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HobbyCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const HobbyCard({
    super.key, 
    required this.title, 
    required this.icon, 
    required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      // take frome Part-1
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(right: 20, left: 30),
              child: Icon(icon, color: Colors.white, size: 30),
            ),
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
