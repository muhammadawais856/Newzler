import 'package:flutter/material.dart';
import 'package:newzler/profile.dart';

class textfield_name extends StatefulWidget {
  const textfield_name({super.key});

  @override
  State<textfield_name> createState() => _textfield_nameState();
}

class _textfield_nameState extends State<textfield_name> {
  @override
  TextEditingController name=TextEditingController();
  TextEditingController lastname=TextEditingController();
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
                  child: TextField(
                    controller: name,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                        label: Text("YOUR FIRST NAME",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                    ),

                  ),
                ),
                SizedBox(width: 15,),
                Expanded(
                  child: TextField(
                    controller: lastname,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                        label: Text("YOUR LAST NAME",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                    ),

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
