import 'package:flutter/material.dart';

class bottom_home extends StatefulWidget {
  const bottom_home({super.key});

  @override
  State<bottom_home> createState() => _bottom_homeState();
}

class _bottom_homeState extends State<bottom_home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.asset("Assets/images/homescreen.png",height: 541,width: 390,),
    );
  }
}
