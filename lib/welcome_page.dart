import 'package:flutter/material.dart';
import 'package:newzler/start_screen.dart';

class welcome_page extends StatefulWidget {
  const welcome_page({super.key});

  @override
  State<welcome_page> createState() => _welcome_pageState();
}

class _welcome_pageState extends State<welcome_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 37,),
          Image.asset('Assets/images/Welcome.png',height: 390,width: 390,),

          Padding(
            padding: const EdgeInsets.only(left: 24,right: 24,top: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Welcome, Darrell",
                  style: TextStyle(fontSize: 14,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.blue),),
                Text("Enjoy our best news engine experience ever.",
                  style: TextStyle(fontSize: 40,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
                SizedBox(height: 25,),
                SizedBox(
                  height: 48,
                  width: 134,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => start_screen()),
                      );

                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF209CEE),
                    ),
                    child: Text("Let’s Start",
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, fontFamily: 'poppins', color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
