import 'dart:async';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart';
import 'login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });
  }


  Widget build(BuildContext context) {
    return  Scaffold(
      body: Container(
        color: Color.fromRGBO(208, 147, 151, 80),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
        
            children: [
              Container(
                width: 200,
                height: 200,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(100),
                  child: Image.network('https://images.nightcafe.studio/ik-seo/jobs/AxmiRxWdc8kIT66eqpSx/AxmiRxWdc8kIT66eqpSx--1--rg6db/pen.jpg?tr=w-1600,c-at_max',))),
              Text(
                "Note Zone",
                style: GoogleFonts.acme(fontSize: 20,color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
