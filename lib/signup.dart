import 'package:flutter/material.dart';
import 'package:newzler/confirm_email.dart';
import 'package:newzler/login.dart';
import 'package:string_validator/string_validator.dart';

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  @override
  TextEditingController firstnameController=TextEditingController();
  TextEditingController lastnameController=TextEditingController();
  TextEditingController usernameController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();

  bool selectedIndex= false;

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
              Text("Sign Up",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 32),),
              Text("Create your Newzler account",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 13,color: Color(0xFF6B6E74)),),
        
              SizedBox(height: 10,),
        
        
              Row(
                children: [
                Expanded(
                  child: TextField(
                    controller: firstnameController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
        
                        label: Text("YOUR FIRSTNAME",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),),
                  
                  ),
                ),
                  SizedBox(width: 20,),
                  Expanded(
                    child: TextField(
                      controller: lastnameController,
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(
                        label: Text("YOUR LASTNAME",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),

                      ),

                    ),
                  )
              ],),
        
        
              SizedBox(height: 10,),
              TextField(
                controller: usernameController,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  label: Text("CHOOSE YOUR USERNAME",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),),
        
              ),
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
              
              
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(onPressed: (){
                    selectedIndex=!selectedIndex;
                    setState(() {
        
                    });
                  },
                      icon: Icon(Icons.check_circle,color: selectedIndex==true?Colors.blue:Colors.black,)),
                  Text("I agree to the Newzler Terms of Service and Privacy Policy",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w500,fontSize: 10),),
        
                ],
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
                    child: Text("Sign Up",
                      style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.white),),
                ),
        
              ),
              SizedBox(height: 15,),
        
              Row(
mainAxisAlignment: MainAxisAlignment.center,
                children: [
        
                  Text("Already have an account?", style: TextStyle(fontSize: 13,fontWeight:  FontWeight.w700,fontFamily: 'poppins'),),
        
                  SizedBox(width: 10,),
        
                  TextButton(onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => login()),
                    );
                  }, child:
                  Text("Login", style: TextStyle(fontSize: 13,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.blue),),)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

