import 'package:flutter/material.dart';
import 'splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vaibhavs App',
      home: SplashScreen(),   // yaha MyHome call hoga
    );
  }
}

// Stateful Widget
class MyHome extends StatefulWidget {
  @override
  State<MyHome> createState() => _MyHomeState();
}

// State Class
class _MyHomeState extends State<MyHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard"),leading: Icon(Icons.menu),),
     
       
    
    );
  }
}