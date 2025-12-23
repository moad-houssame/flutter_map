
import 'package:flutter/material.dart';
import 'exercises/exercise1.dart';
import 'exercises/exercise2.dart';
import 'exercises/exercise3.dart';
import 'exercises/exercise4.dart';
import 'exercises/gps_tracker.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Map Exercises',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  final List<Map<String, dynamic>> exercises = [
    {'title': 'Exercise 1: Simple Map', 'page': Exercise1()},
    {'title': 'Exercise 2: Single Marker', 'page': Exercise2()},
    {'title': 'Exercise 3: Multiple Markers', 'page': Exercise3()},
    {'title': 'Exercise 4: Interactive Markers', 'page': Exercise4()},
    {'title': 'Exercise 5: Custom Marker', 'page': Exercise5()},
    {'title': 'GPS Tracker', 'page': GpsTrackerScreen()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menu Principal'),
      ),
      body: ListView.builder(
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(exercises[index]['title']),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => exercises[index]['page'],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
