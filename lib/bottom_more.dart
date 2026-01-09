import 'package:flutter/material.dart';
import 'package:newzler/account_setting.dart';
import 'package:newzler/bookmark.dart';
import 'package:newzler/category.dart';
import 'package:newzler/language_select.dart';
import 'package:newzler/publisher.dart';
import 'package:newzler/notification.dart';
import 'package:newzler/theme.dart';

import 'Models/dynamic_account.dart';

class bottom_more extends StatefulWidget {
  const bottom_more({super.key});

  @override
  State<bottom_more> createState() => _bottom_moreState();
}

class _bottom_moreState extends State<bottom_more> {
  @override
  List<more_model> more = [
    more_model('Assets/images/notification.png', 'Notifications',notification()),
    more_model('Assets/images/theme.png', 'Theme',theme()),
    more_model('Assets/images/bookmark.png', 'My Bookmark',bookmark()),
    more_model('Assets/images/publisher.png', 'My Publisher',publisher()),
    more_model('Assets/images/language1.png', 'My Language',language_select()),
    more_model('Assets/images/category.png', 'My Category ',category()),
    more_model('Assets/images/about.png', 'About'),
    more_model('Assets/images/privacy.png', 'Privacy'),
    more_model('Assets/images/terms.png', 'Terms'),
    more_model('Assets/images/app.png', 'Share this App'),
    more_model('Assets/images/star.png', 'Rate this App'),
    more_model('Assets/images/facebook1.png', 'Follow on Facebook'),
    more_model('Assets/images/twitter1.png', 'Follow on Twitter'),
    more_model('Assets/images/instagram1.png', 'Follow on Instagram'),


  ];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: Text("Account",
          style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),),
      body: Column(
        children: [
          ListTile(
            leading: Image.asset('Assets/images/accounticon.png',height: 60,width: 60,),
            title: Row(
              children: [
                Text("Darrell Chan",
                  style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
                IconButton(onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => account_setting()),
                  );
                }, icon: Icon(Icons.arrow_forward_ios,color: Colors.blue,))
              ],
            ),
            subtitle:Text("abc123@example.com",
              style: TextStyle(fontSize: 12,fontWeight:  FontWeight.w500,fontFamily: 'poppins',color: Colors.black),),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: more.length,
              itemBuilder: (context, i) {
                return ListTile(
                  leading: Image.asset(more[i].image, width: 24, height: 24),
                  title: Text(
                    more[i].title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'poppins',),
                  ),
                  onTap: (){
                    if (more[i].page != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => more[i].page!),
                      );
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
