import 'dart:async';

import 'package:flutter/material.dart';
import 'package:newzler/homescreen.dart';

class splashscreen extends StatefulWidget {
  const splashscreen({super.key});

  @override
  State<splashscreen> createState() => _splashscreenState();
}

class _splashscreenState extends State<splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const homescreen()),
      );
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 260,),
            Image.asset("Assets/images/icon.png",height: 144,width: 144),
            SizedBox(height: 80),
            Text("Newzler",style: TextStyle(fontSize: 36,fontWeight: FontWeight.w400,fontFamily: 'Quanto'),),

            SizedBox(height: 120,),
            CircularProgressIndicator(

              color: Colors.blue, // Blue-colored loading circle
            ),

          ],
        ),
      ),
    );
  }
}
