import 'package:flutter/material.dart';
import 'package:newzler/profile.dart';

class textfield_email extends StatefulWidget {
  const textfield_email({super.key});



  @override
  State<textfield_email> createState() => _textfield_emailState();
}

class _textfield_emailState extends State<textfield_email> {
  @override
  TextEditingController email=TextEditingController();
  TextEditingController newemail=TextEditingController();
  TextEditingController confirmemail=TextEditingController();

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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Your email address",
                style: TextStyle(fontSize: 32,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
              SizedBox(height: 10,),
               TextField(
                controller: email,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  label: Text("YOUR CURRENT PASSWORD",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                ),
          
              ),
               SizedBox(height: 15,),
               TextField(
                controller: newemail,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  label: Text("YOUR NEW EMAIL ADDRESS",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                ),
          
              ),
               SizedBox(height: 15,),
               TextField(
                controller: confirmemail,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  label: Text("CONFIRM YOUR NEW EMAIL ADDRESS",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                ),
          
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
      ),
    );
  }
}
