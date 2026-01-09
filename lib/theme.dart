import 'package:flutter/material.dart';
import 'package:newzler/Models/dynamic_account.dart';

class theme extends StatefulWidget {
  const theme({super.key});

  @override
  State<theme> createState() => _themeState();
}

class _themeState extends State<theme> {
  @override
  List<theme_page> more = [
    theme_page(title: 'Day', icon: Icons.check_circle_outline_rounded),
    theme_page(title: 'Night', icon: Icons.check_circle_outline_rounded),
    theme_page(title: 'Auto', icon: Icons.check_circle_outline_rounded)

  ];
  int selectedIndex=-1;

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios),),
        title: Text("Theme",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 16),),
        centerTitle: true,
      ),
      body: Column(

        children: [
          Expanded(
            child: ListView.builder(
              itemCount: more.length,
              itemBuilder: (context, i) {
                return ListTile(
                  title: Text(
                    more[i].title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'poppins',),
                  ),
                  trailing: Icon(more[i].icon,color: selectedIndex == i ? Colors.blue : Colors.white,),
                  onTap: (){
                    setState(() {
                      selectedIndex = i;
                    });

                  },

                );
              },
            ),
          ),

          Visibility(
            visible: selectedIndex==2,
            child: Padding(
              padding: const EdgeInsets.only(left: 20,right: 20),
              child: Column(
                crossAxisAlignment:CrossAxisAlignment.start ,
                children: [
                  Text("your night mode time", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, fontFamily: 'poppins',),),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("07 : 00 PM", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'poppins',),),
                      Text("To", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'poppins',),),
                      Text("07 : 00 AM", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'poppins',),),

                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 500,)
        ],
      ),
    );
  }
}
