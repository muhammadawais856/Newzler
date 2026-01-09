import 'package:flutter/material.dart';
import 'package:newzler/confirm_email.dart';
import 'package:newzler/recover_password.dart';
import 'package:newzler/recover_username.dart';
import 'package:newzler/signup.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  @override

  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();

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
              Text("Login",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 32),),
              Text("Using your email or username and password",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 13,color: Color(0xFF6B6E74)),),

              SizedBox(height: 10,),


              SizedBox(height: 10,),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  label: Text("YOUR EMAIL",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),),

              ),
              SizedBox(height: 10,),
              TextField(
                controller: passwordController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    label: Text("YOUR PASSWORD",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                    suffixIcon: Icon(Icons.visibility)
                ),

              ),
              SizedBox(height: 15,),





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
                  // if(passwordController.text.isEmpty){
                  //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("password cannot be empty"),));
                  //   return;
                  // }
                  // if(passwordController.text.length<6){
                  //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("password must be greater than 6 digits"),));
                  //   return;
                  // }

                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => confirm_email()),
                  );
                },
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF209CEE),),
                  child: Text("Login",
                    style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.white),),
                ),

              ),
              SizedBox(height: 150,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextButton(onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => recover_password()),
                    );
                  },
                    child: Text(" Forgot your password?", style: TextStyle(fontSize: 13,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),),
                  TextButton(onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => recover_username()),
                    );
                  },
                    child: Text("Forgot your username?", style: TextStyle(fontSize: 13,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color:Colors.black),),),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Text("Don't have an account?", style: TextStyle(fontSize: 13,fontWeight:  FontWeight.w700,fontFamily: 'poppins'),),

                      SizedBox(width: 10,),

                      TextButton(onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => signup()),
                        );
                      }, child:
                      Text("Signup", style: TextStyle(fontSize: 13,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.blue),),)
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
