import 'package:flutter/material.dart';
import 'package:newzler/appear.dart';
import 'package:newzler/bottom_home.dart';
import 'package:newzler/bottom_more.dart';
import 'package:newzler/bottom_search.dart';
import 'package:newzler/bottom_trending.dart';
import 'package:newzler/bottom_video.dart';
import 'package:newzler/login.dart';
import 'package:newzler/welcome_page.dart';

class start_screen extends StatefulWidget {
  const start_screen({super.key});

  @override
  State<start_screen> createState() => _start_screenState();
}

class _start_screenState extends State<start_screen> {
  int selectedindex = 0;
  List<Widget> screenlist = [
    bottom_home(),
    bottom_trending(),
    bottom_video(),
    bottom_search(),
    bottom_more(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: screenlist.elementAt(selectedindex),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        onTap: (val) {
          setState(() {
            selectedindex = val;
          });
        },
        currentIndex: selectedindex,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items:  [
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('Assets/images/home.png')), label: "Home",),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('Assets/images/trending.png')), label: "Trending",),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('Assets/images/play.png')), label: "video",),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('Assets/images/search.png')), label: "Search",),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('Assets/images/more.png')), label: "More",),

        ],
      ),
    );
  }
}
