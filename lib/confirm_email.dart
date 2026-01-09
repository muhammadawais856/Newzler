import 'package:flutter/material.dart';
import 'package:newzler/appear.dart';

class confirm_email extends StatefulWidget {
  const confirm_email({super.key});

  @override
  State<confirm_email> createState() => _confirm_emailState();
}

class _confirm_emailState extends State<confirm_email> {
  @override
  TextEditingController Controller=TextEditingController();
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            SizedBox(height: 30,),
            Text("Confirm your email address", style: TextStyle(fontSize: 32,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),

            SizedBox(height: 20,),

            TextField(
              controller: Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                label: Text("CONFIRMATION CODE",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                  suffixIcon: Icon(Icons.clear)
              ),

            ),

            SizedBox(height: 20,),
            Text("Please check your email svarup03@gmail.com to confirm your registration", style: TextStyle(fontSize: 11,fontWeight:  FontWeight.w600,fontFamily: 'poppins',color: Colors.black),),

SizedBox(height: 30,),
            SizedBox(
              height: 60,
              width: 320,
              child: ElevatedButton(onPressed: (){

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => appear()),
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
                Controller.clear();

              },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Color(0xFFC4C4C4), ),),
                child: Text("Resend",
                  style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
              ),

            ),
          ],
        ),
      ),
    );
  }
}
