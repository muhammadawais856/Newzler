import 'package:flutter/material.dart';
import 'package:newzler/profile.dart';

class textfield_number extends StatefulWidget {
  const textfield_number({super.key});

  @override
  State<textfield_number> createState() => _textfield_numberState();
}

class _textfield_numberState extends State<textfield_number> {
  @override
  TextEditingController number=TextEditingController(text: "+92");
  TextEditingController lastnumber=TextEditingController();
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: GestureDetector(
              onTap: (){ Navigator.pop(context);},
              child: Image.asset('Assets/images/arrow.png',height: 32,width: 32,fit: BoxFit.contain,)),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('Assets/images/close.png',height: 32,width: 32,),
          )
        ],

      ),

      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Profile",
              style: TextStyle(fontSize: 32,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
            SizedBox(height: 10,),

            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: TextField(
                    controller: number,
                    readOnly: true,
                    style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w500,fontSize: 20),

                  ),
                ),
                SizedBox(width: 15,),
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: lastnumber,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '333-7479854'

                    ),
                    style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w500,fontSize: 20),


                  ),
                ),
              ],
            ),

            SizedBox(height: 50,),

            SizedBox(
              height: 60,
              width: 320,
              child: ElevatedButton(onPressed: (){

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => profile()),
                );
              },
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF209CEE),),
                child: Text("Update",
                  style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.white),),
              ),

            ),
          ],
        ),
      ),

    );
  }
}
