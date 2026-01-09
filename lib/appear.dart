import 'package:flutter/material.dart';
import 'package:newzler/language.dart';

class appear extends StatefulWidget {
  const appear({super.key});

  @override
  State<appear> createState() => _appearState();
}

class _appearState extends State<appear> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            SizedBox(height: 30,),
            Text("How you will appear?", style: TextStyle(fontSize: 32,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),

            SizedBox(height: 50,),
            Center(child: Image.asset('Assets/images/picker.png',height: 120,width: 120,)),
            SizedBox(height: 50,),


            SizedBox(
              height: 60,
              width: 320,
              child: ElevatedButton(onPressed: (){

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => language()),
                );
              },
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF209CEE),),
                child: Text("Continue",
                  style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.white),),
              ),

            ),

            SizedBox(height: 25,),

            SizedBox(
              height: 60,
              width: 320,
              child: OutlinedButton(onPressed: (){


              },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Color(0xFFC4C4C4), ),),
                child: Text("Skip",
                  style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
              ),

            ),
          ],
        ),
      ),
    );
  }
}
