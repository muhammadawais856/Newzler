import 'package:flutter/material.dart';

import 'Models/dynamic_account.dart';

class publisher extends StatefulWidget {
  const publisher({super.key});

  @override
  State<publisher> createState() => _publisherState();
}

class _publisherState extends State<publisher> {
  @override
  TextEditingController Controller = TextEditingController();
  List<int> SelectedIndex=[];

  List<publisher_page> more = [
   publisher_page(image: 'Assets/images/publisher.png', title: "All Publishers", icon: Icons.check_circle_outline_rounded),
    publisher_page(image: 'Assets/images/nation.png', title: "News Nation", icon: Icons.check_circle_outline_rounded),
    publisher_page(image: 'Assets/images/india.png', title: "Times Of India", icon: Icons.check_circle_outline_rounded),
    publisher_page(image: 'Assets/images/india2.png', title: "News Nation", icon: Icons.check_circle_outline_rounded),
    publisher_page(image: 'Assets/images/gadget.png', title: "Gadgets Now", icon: Icons.check_circle_outline_rounded),
    publisher_page(image: 'Assets/images/india3.png', title: "India Today", icon: Icons.check_circle_outline_rounded),
    publisher_page(image: 'Assets/images/Swirlster.png', title: "Swirlster", icon: Icons.check_circle_outline_rounded)
    
  ];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios),),
        title: Text("My Publisher",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 16),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: Controller,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.black),
                ),
                label: Text("Search"),
                prefixIcon: Icon(Icons.search),
                suffixIcon: IconButton(onPressed: (){
                  Controller.clear();
                }, icon: Icon(Icons.close)),
              ),
            ),
            const Divider(),
            SizedBox(
              height: 10,
            ),

            Text('Customize news across all categories',style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'poppins',),),

            Expanded(
              child: ListView.builder(
                itemCount: more.length,
                itemBuilder: (context, i) {
                  return ListTile(
                    leading: Image.asset(more[i].image, width: 24, height: 24),
                    title: Text(more[i].title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'poppins',),),
                    trailing: Icon(
                      more[i].icon,
                      color: SelectedIndex.contains(i) ? Colors.blue : Colors.grey, // Corrected color parameter
                    ),
                    onTap: (){
                      if(SelectedIndex.contains(i))
                      {
                        SelectedIndex.remove(i);
                      }
                      else{
                        SelectedIndex.add(i);
                      }
                      setState(() {

                      });
                      
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
