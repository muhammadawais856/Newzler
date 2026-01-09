import 'package:flutter/material.dart';
import 'package:newzler/profile.dart';

class textfield_gender extends StatefulWidget {
  const textfield_gender({super.key});

  @override
  State<textfield_gender> createState() => _textfield_genderState();
}

class _textfield_genderState extends State<textfield_gender> {
  @override
  String? selectedGender;
  List<String> genders = ["Male", "Female"];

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
            Text("Your gender",
              style: TextStyle(fontSize: 32,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
            SizedBox(height: 30,),
            Text("YOUR GENDER",
              style: TextStyle(fontSize: 10,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
            SizedBox(height: 10,),

            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                label: Text("Gender",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),

              ),
              items: genders.map((gender) => DropdownMenuItem(
                value: gender,
                child: Text(gender),)).toList(),
              onChanged: (value) {
                setState(() {
                  selectedGender = value;
                });
              },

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
