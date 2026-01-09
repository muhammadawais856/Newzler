import 'package:flutter/material.dart';
import 'package:newzler/confirm_password.dart';

class update_password extends StatefulWidget {
  const update_password({super.key});

  @override
  State<update_password> createState() => _update_passwordState();
}

class _update_passwordState extends State<update_password> {
  @override

  TextEditingController password=TextEditingController();
  TextEditingController updatepassword=TextEditingController();
  TextEditingController confirmpassword=TextEditingController();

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Change password",
              style: TextStyle(fontSize: 32,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
            SizedBox(height: 10,),

            TextField(
              controller: password,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                label: Text("YOUR CURRENT PASSWORD",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                  suffixIcon: Icon(Icons.visibility)
              ),

            ),
            SizedBox(height: 10,),

            TextField(
              controller: updatepassword,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                label: Text("YOUR NEW PASSWORD",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                  suffixIcon: Icon(Icons.visibility)
              ),

            ),
            SizedBox(height: 10,),

            TextField(
              controller: confirmpassword,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                label: Text("CONFIRM YOUR NEW PASSWORD",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                  suffixIcon: Icon(Icons.visibility)
              ),

            ),

            SizedBox(height: 50,),
            SizedBox(
              height: 60,
              width: 320,
              child: ElevatedButton(onPressed: (){

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => confirm_password()),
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
