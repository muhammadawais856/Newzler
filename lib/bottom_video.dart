import 'package:flutter/material.dart';
import 'package:newzler/Models/dynamic_account.dart';

class bottom_video extends StatefulWidget {
  const bottom_video({super.key});

  @override
  State<bottom_video> createState() => _bottom_videoState();
}

class _bottom_videoState extends State<bottom_video> {
  @override
  List<video_page> video = [
    video_page(image1: 'Assets/images/video1.png', image2: 'Assets/images/new18.png', title: "The fate of millions of Americans rests on Biden's economic team", subtitle: "5 hours ago    |     News18"),
    video_page(image1: 'Assets/images/video2.png', image2: 'Assets/images/new18.png', title: "The fate of millions of Americans rests on Biden's economic team", subtitle: "5 hours ago    |     News18"),

  ];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Videos",
          style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Live News", style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
          SizedBox(height: 20,),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Column(
                  children: [
                    Image.asset('Assets/images/india.png',height: 60,width: 60,),
                    Text("Times of India", style: TextStyle(fontSize: 11,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
                  ],
                ),SizedBox(width: 10,),

                Column(
                  children: [
                    Image.asset('Assets/images/nation.png',height: 60,width: 60,),
                    Text("News Nation", style: TextStyle(fontSize: 11,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
                  ],
                ),SizedBox(width: 10,),

                Column(
                  children: [
                    Image.asset('Assets/images/india2.png',height: 60,width: 60,),
                    Text("India TV", style: TextStyle(fontSize: 11,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
                  ],
                ),SizedBox(width: 10,),

                Column(
                  children: [
                    Image.asset('Assets/images/india3.png',height: 60,width: 60,),
                    Text("India Today", style: TextStyle(fontSize: 11,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
                  ],
                ),SizedBox(width: 10,),

                Column(
                  children: [
                    Image.asset('Assets/images/zee.png',height: 60,width: 60,),
                    Text("Zee TV", style: TextStyle(fontSize: 11,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
                  ],
                ),SizedBox(width: 10,),

                Column(
                  children: [
                    Image.asset('Assets/images/Ajtak.png',height: 60,width: 60,),
                    Text("Ajtak", style: TextStyle(fontSize: 11,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
                  ],
                ),SizedBox(width: 10,),

              ],
            ),
          ),

            SizedBox(height: 20,),

            Text("Recommend", style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),

            Expanded(
              child: ListView.builder(
                itemCount: video.length,
                itemBuilder: (context, i) {
                  return Column(
                    children: [
                      Image.asset(video[i].image1, width: 354, height: 200),
                      SizedBox(height: 20,),
                      Row(

                        children: [
                          Image.asset(video[i].image2, width: 36, height: 36),
                          SizedBox(width: 20,),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  video[i].title,
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'poppins',),
                                ),
                                SizedBox(height: 10,),
                                Text(
                                  video[i].subtitle,
                                  style: TextStyle(fontSize: 9, fontWeight: FontWeight.w500, fontFamily: 'poppins',),
                                ),


                              ],
                            ),
                          )
                        ],
                      ),

                    ],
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
