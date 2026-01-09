import 'package:flutter/material.dart';

import 'Models/dynamic_account.dart';

class bottom_search extends StatefulWidget {
  const bottom_search({super.key});

  @override
  State<bottom_search> createState() => _bottom_searchState();
}

class _bottom_searchState extends State<bottom_search> {
  @override
  List<search_page> search = [
    search_page(title: 'Anbazhangan'),
    search_page(title: 'Biden'),
    search_page(title: 'Chanels'),
    search_page(title: 'Isha'),
    search_page(title: 'Malayalam'),
    search_page(title: 'Women’s Day'),

  ];
  TextEditingController Controller = TextEditingController();
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios)),
        title: Text("Search",
          style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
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

            SizedBox(height: 25,),

            ListTile(
              title: Text("Recent Searches",
                style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.delete,color: Colors.red,)),
            ),
            Row(
              children: [
                SizedBox(width: 15,),
                Text("Biden",
                  style: TextStyle(fontSize: 11,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.blue),),
                SizedBox(width: 20,),
                Text("Anderson Cooper",
                  style: TextStyle(fontSize: 11,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.blue),),
                SizedBox(width: 20,),
                Text("Trump",
                  style: TextStyle(fontSize: 11,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.blue),),
              ],
            ),
            SizedBox(height: 25,),
            Row(
              children: [
                SizedBox(width: 15,),
                Image.asset('Assets/images/searchtrending.png',height: 24,width: 24,),
                SizedBox(width: 20,),
                Text("Trending",
                  style: TextStyle(fontSize: 14,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
              ],
            ),
            SizedBox(height: 25,),
            Expanded(

              child: GridView.builder(
                itemCount: search.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 5,
                      childAspectRatio: 5
                  ), itemBuilder:(context,i)
              {
                return Text(search[i].title,
                  style: TextStyle(fontSize: 14,fontWeight:  FontWeight.w500,fontFamily: 'poppins',color: Colors.black),);

              }),
            ),
          ],
        ),
      ),
    );
  }
}
