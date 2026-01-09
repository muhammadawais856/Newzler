import 'package:flutter/material.dart';
import 'package:newzler/account_setting.dart';

class profile_picture extends StatefulWidget {
  const profile_picture({super.key});

  @override
  State<profile_picture> createState() => _profile_pictureState();
}

class _profile_pictureState extends State<profile_picture> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios),),
        title: Text("Account Settings",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 16),),
        centerTitle: true,
      ),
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
                  MaterialPageRoute(builder: (context) => account_setting()),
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
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => account_setting()),
                );


              },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Color(0xFFC4C4C4), ),),
                child: Text("Remove",
                  style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
              ),

            ),
          ],
        ),
      ),
    );
  }
}
