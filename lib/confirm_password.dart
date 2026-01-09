import 'package:flutter/material.dart';
import 'package:newzler/account_setting.dart';

class confirm_password extends StatefulWidget {
  const confirm_password({super.key});

  @override
  State<confirm_password> createState() => _confirm_passwordState();
}

class _confirm_passwordState extends State<confirm_password> {
  @override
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
            Text("Create password",
              style: TextStyle(fontSize: 32,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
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
                  MaterialPageRoute(builder: (context) => account_setting()),
                );
              },
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF209CEE),),
                child: Text("Create",
                  style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.white),),
              ),

            ),

          ],
        ),
      ),

    );
  }
}
