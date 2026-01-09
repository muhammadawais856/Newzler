import 'package:flutter/material.dart';

import 'Models/dynamic_account.dart';

class bottom_trending extends StatefulWidget {
  const bottom_trending({super.key});

  @override
  State<bottom_trending> createState() => _bottom_trendingState();
}

class _bottom_trendingState extends State<bottom_trending> {
  @override
  List<trending_page> trending = [
    trending_page(image1: 'Assets/images/search1.png', image2: 'Assets/images/new18.png', title: "A protester carries the Confederate flag after breaching US Capitol security", subtitle: "5 hours ago    |     News18"),
    trending_page(image1: 'Assets/images/search2.png', image2: 'Assets/images/new18.png', title: "A protester carries the Confederate flag after breaching US Capitol security", subtitle: "5 hours ago    |     News18"),


  ];
  List<int> SelectedIndex=[];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Search",
          style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: ListView.builder(
          itemCount: trending.length,
          itemBuilder: (context, i) {
            return Column(
              children: [
                Image.asset(trending[i].image1, width: 354, height: 200),
                SizedBox(height: 20,),
                Row(

                  children: [
                    Image.asset(trending[i].image2, width: 36, height: 36),
                    SizedBox(width: 20,),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            trending[i].title,
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'poppins',),
                          ),
                          SizedBox(height: 10,),
                          Text(
                            trending[i].subtitle,
                            style: TextStyle(fontSize: 9, fontWeight: FontWeight.w500, fontFamily: 'poppins',),
                          ),


                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    GestureDetector(onTap: (){
                      showModalBottomSheet(context: context, builder: (context){
                        return Container(
                          //height: 30,
                          width: MediaQuery.of(context).size.width,
                          child: Column( mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(height: 30,),
                              Text("React"),
                              SizedBox(height: 30,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Column(children: [Image.asset("Assets/images/sheetlike.png", width: 24, height: 24), Text("Like")],),
                                  Column(children: [Image.asset("Assets/images/sheetlove.png", width: 24, height: 24), Text("Love")],),
                                  Column(children: [Image.asset("Assets/images/sheethaha.png", width: 24, height: 24), Text("Haha")],),
                                  Column(children: [Image.asset("Assets/images/sheetwow.png", width: 24, height: 24), Text("wow")],),
                                  Column(children: [Image.asset("Assets/images/sheetsad.png", width: 24, height: 24), Text("sad")],),
                                  Column(children: [Image.asset("Assets/images/sheetangry.png", width: 24, height: 24), Text("angry")],),

                                ],
                              ),
                              SizedBox(height: 50,),

                            ],
                          ),
                        );
                      });

                    },
                        child: Image.asset("Assets/images/searchlike.png", width: 24, height: 24)
                    ),
                    GestureDetector(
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
                        child: Image.asset("Assets/images/searchbookmark.png",color:SelectedIndex.contains(i) ? Colors.blue : Colors.black, width: 24, height: 24)),


                    GestureDetector(
                      onTap: (){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Center(child: Text("Copied!",style: TextStyle(color: Colors.black),)),backgroundColor: Colors.white,behavior: SnackBarBehavior.floating,));
                        return;

                      },
                        child: Image.asset("Assets/images/searchcopy.png", width: 24, height: 24)),

                    GestureDetector(onTap: (){
                      showModalBottomSheet(context: context, builder: (context){
                        return Container(
                          //height: 30,
                          width: MediaQuery.of(context).size.width,
                          child: Column( mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(height: 30,),
                              Text("React"),
                              SizedBox(height: 30,),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    SizedBox(width: 15,),
                                    Column(children: [Image.asset("Assets/images/trendingwatsapp.png", width: 48, height: 48), Text("WhatsApp")],),
                                    SizedBox(width: 15,),
                                    Column(children: [Image.asset("Assets/images/trendingtwitter.png", width: 48, height: 48), Text("Twitter")],),SizedBox(width: 15,),
                                    Column(children: [Image.asset("Assets/images/trendingfacebook.png", width: 48, height: 48), Text("Facebook")],),SizedBox(width: 15,),
                                    Column(children: [Image.asset("Assets/images/trendingyoutube.png", width: 48, height: 48), Text("Youtube")],),SizedBox(width: 15,),
                                    Column(children: [Image.asset("Assets/images/trendinglink.png", width: 48, height: 48), Text("Copy Link")],),SizedBox(width: 15,),
                                    Column(children: [Image.asset("Assets/images/trendingmore.png", width: 48, height: 48), Text("More")],),SizedBox(width: 15,),
                                
                                  ],
                                ),
                              ),
                              SizedBox(height: 50,),

                            ],
                          ),
                        );
                      });

                    },
                        child: Image.asset("Assets/images/searchshare.png", width: 24, height: 24),
                    ),


                  ],
                ),
                SizedBox(height: 15,),

              ],
            );
          },
        ),
      ),
    );
  }
}
