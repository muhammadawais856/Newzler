import 'package:flutter/material.dart';
import 'package:newzler/textfield_birthday.dart';
import 'package:newzler/textfield_country.dart';
import 'package:newzler/textfield_email.dart';
import 'package:newzler/textfield_gender.dart';
import 'package:newzler/textfield_name.dart';
import 'package:newzler/textfield_number.dart';

class profile extends StatefulWidget {
  const profile({super.key});

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  @override
  TextEditingController name=TextEditingController();
  TextEditingController username=TextEditingController();
  TextEditingController email=TextEditingController();
  TextEditingController mobile=TextEditingController();
  TextEditingController birthday=TextEditingController();
  TextEditingController gender=TextEditingController();
  TextEditingController country=TextEditingController();
  TextEditingController timezone=TextEditingController();
  TextEditingController login=TextEditingController();
  TextEditingController member=TextEditingController();

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios),),
        title: Text("Account Settings",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 16),),
        centerTitle: true,
      ),
      body:SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Profile",
                style: TextStyle(fontSize: 32,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
              SizedBox(height: 10,),

              TextField(
                controller: name,
                readOnly: true,
                //keyboardType: TextInputType.name,
                decoration: InputDecoration(
                    label: Text("NAME",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                    suffixIcon: IconButton(onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => textfield_name()),
                      );
                    }, icon: Icon(Icons.arrow_forward_ios))
                ),

              ),
              SizedBox(height: 10,),

              TextField(
                controller: username,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                    label: Text("USER NAME",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),

                ),

              ),
              SizedBox(height: 10,),

              TextField(
                controller: email,
                readOnly: true,
                //keyboardType: TextInputType.name,
                decoration: InputDecoration(
                    label: Text("EMAIL ADDRESS",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                    suffixIcon: IconButton(onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => textfield_email()),
                      );
                    }, icon: Icon(Icons.arrow_forward_ios))
                ),

              ),
              SizedBox(height: 10,),

              TextField(
                controller: mobile,
                readOnly: true,
                //keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    label: Text("MOBILE NUMBER",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                    suffixIcon: IconButton(onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => textfield_number()),
                      );
                    }, icon: Icon(Icons.arrow_forward_ios))
                ),

              ),
              SizedBox(height: 10,),

              TextField(
                controller: birthday,
                readOnly: true,
                //keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    label: Text("BIRTHDAY",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                    suffixIcon: IconButton(onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => textfield_birthday()),
                      );
                    }, icon: Icon(Icons.arrow_forward_ios))
                ),

              ),
              SizedBox(height: 10,),

              TextField(
                controller: gender,
                readOnly: true,
                //keyboardType: TextInputType.name,
                decoration: InputDecoration(
                    label: Text("GENDER",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                    suffixIcon: IconButton(onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => textfield_gender()),
                      );
                    }, icon: Icon(Icons.arrow_forward_ios))
                ),

              ),
              SizedBox(height: 10,),

              TextField(
                controller: country,
               readOnly: true,
               // keyboardType: TextInputType.name,
                decoration: InputDecoration(
                    label: Text("COUNTRY",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),
                    suffixIcon:IconButton(onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => textfield_country()),
                      );
                    }, icon: Icon(Icons.arrow_forward_ios))
                ),

              ),
              SizedBox(height: 10,),

              TextField(
                controller: timezone,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    label: Text("TIMEZONE",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),

                ),

              ),
              SizedBox(height: 10,),

              TextField(
                controller: login,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    label: Text("LAST LOGIN",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),

                ),

              ),
              SizedBox(height: 10,),

              TextField(
                controller: member,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    label: Text("MEMBER SINCE",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),

                ),

              ),
              SizedBox(height: 10,),
            ],
          ),
        ),
      )

    );
  }
}
