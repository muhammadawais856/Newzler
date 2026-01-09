import 'package:flutter/material.dart';
import 'package:newzler/language_select.dart';
import 'package:newzler/welcome_page.dart';

class language extends StatefulWidget {
  const language({super.key});

  @override
  State<language> createState() => _languageState();
}

class _languageState extends State<language> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            SizedBox(height: 50,),
          Image.asset('Assets/images/language.png',height: 270,width: 290,),
            SizedBox(height: 50,),
            Text("Which languages you prefer to read the news?", style: TextStyle(fontSize: 14,fontWeight:
            FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
            SizedBox(height: 20,),
            SizedBox(
              height: 60,
              width: 320,
              child: OutlinedButton(onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => language_select()),
                );
              },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Color(0xFFC4C4C4), ),),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text("Language",style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w600,fontFamily: 'poppins',color: Colors.blue),),
                      SizedBox(width: 15,),
                      Icon(Icons.arrow_drop_down_circle_outlined,color: Colors.black,),


                    ],
                  ),


              ),
            ),

            SizedBox(height: 150,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  height: 60,
                  width: 150,
                  child: OutlinedButton(onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => welcome_page()),
                    );


                  },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Color(0xFFC4C4C4), ),),
                    child: Text("Skip",
                      style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
                  ),

                ),

                SizedBox(width: 10,),

                SizedBox(
                  height: 60,
                  width: 150,
                  child: ElevatedButton(onPressed: (){

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => welcome_page()),
                    );
                  },
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF209CEE),),
                    child: Text("Done",
                      style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.white),),
                  ),

                ),

              ],
            )
          ],
        ),
      ),
    );
  }
}
