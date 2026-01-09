import 'package:flutter/material.dart';
import 'package:newzler/login.dart';

class recover_username extends StatefulWidget {
  const recover_username({super.key});

  @override
  State<recover_username> createState() => _recover_usernameState();
}

class _recover_usernameState extends State<recover_username> {
  @override
  TextEditingController emailController=TextEditingController();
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
          padding: const EdgeInsets.only(left: 30,right: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15,),
              Text("Forgot your username?",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 32),),
              Text("Give your email address you used during registration",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 13,color: Color(0xFF6B6E74)),),
              SizedBox(height: 30,),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  label: Text("YOUR EMAIL",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),),

              ),

              SizedBox(height: 50,),
              SizedBox(
                height: 60,
                width: 320,
                child: ElevatedButton(onPressed: (){

                  // if(emailController.text.isEmpty){
                  //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Email cannot be empty"),));
                  //   return;
                  // }
                  // if(!emailController.text.isEmail){
                  //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Enter valid email"),));
                  //   return;
                  // }

                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => login()),
                  );
                },
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF209CEE),),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.mail,color: Colors.white,),

                        SizedBox(width: 15,),
                        Text("Recover",style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w600,fontFamily: 'poppins',color: Colors.white),),

                      ],
                    )
                ),

              ),
            ],
          ),
        ),
      ),

    );
  }
}
