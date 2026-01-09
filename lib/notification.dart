import 'package:flutter/material.dart';

import 'Models/dynamic_account.dart';

class notification extends StatefulWidget {
  const notification({super.key});

  @override
  State<notification> createState() => _notificationState();
}

class _notificationState extends State<notification> {
  @override
  List<notification_page> more = [
    notification_page(title: "Breaking News",isSwitchOn: false),
    notification_page(title: "Cricket Score Update",isSwitchOn: false),



  ];
  bool isSwitch=false;
  
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios),),
        title: Text("Notifications",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 16),),
        centerTitle: true,
      ),
      body: ListView.builder(
          itemCount: more.length,
          itemBuilder: (context, i) {
            return ListTile(
              title: Text(
                more[i].title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'poppins',),
              ),
              trailing: Switch(
                value: more[i].isSwitchOn,
                activeColor: Colors.white,
                activeTrackColor: Colors.blue,
                inactiveTrackColor: Colors.white,
                onChanged: (value){
                  setState(() {
                    more[i].isSwitchOn = value;
                  });
                },
              ),




            );
          },
        ),

    );
  }
}
