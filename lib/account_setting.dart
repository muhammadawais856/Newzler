import 'package:flutter/material.dart';
import 'package:newzler/appear.dart';
import 'package:newzler/profile.dart';
import 'package:newzler/profile_picture.dart';
import 'package:newzler/update_password.dart';

import 'Models/dynamic_account.dart';

class account_setting extends StatefulWidget {
  const account_setting({super.key});

  @override
  State<account_setting> createState() => _account_settingState();
}

class _account_settingState extends State<account_setting> {
  @override

  List<account_setting_page> more = [
    account_setting_page(title: 'Profile',page: profile()),
    account_setting_page(title: 'Profile Photo',page: profile_picture()),
    account_setting_page(title: 'Change Password',page: update_password()),
    account_setting_page(title: 'Create Password'),
    account_setting_page(title: 'Logout',isicon: true),
    account_setting_page(title: 'Logout From All Devices',isicon: true),
    account_setting_page(title: 'Delete Account',isicon: true),

  ];

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios),),
        title: Text("Account Settings",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 16),),
        centerTitle: true,
      ),
      body:ListView.builder(
        itemCount: more.length,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text(more[i].title,
              style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w600,fontFamily: 'poppins',color: Colors.black),),
            trailing:more[i].isicon?null:IconButton(onPressed: (){
              if(more[i].isicon==false){
                if (more[i].page != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => more[i].page!),
                  );
                }

              }

            }, icon: Icon(Icons.arrow_forward_ios,color: Colors.blue,))
          );
        },
      ),

    );
  }
}
