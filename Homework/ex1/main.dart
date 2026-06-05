import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
// //------------------------------------------------------
// // Part-1
// //------------------------------------------------------

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(40),
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 20, left: 30),
                      child: Icon(
                        Icons.travel_explore,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    Text(
                      'Travelling',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                 ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

