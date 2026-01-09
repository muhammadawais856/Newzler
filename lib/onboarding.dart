import 'package:flutter/material.dart';
import 'package:newzler/signup.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:newzler/Models/onboarding.dart';


class onboardingview extends StatefulWidget {
  onboardingview({super.key});


  @override
  State<onboardingview> createState() => _onboardingviewState();
}

class _onboardingviewState extends State<onboardingview> {
  List<onboardingmodel> list=[

    onboardingmodel(image: 'Assets/images/onboarding1.png', title: "Trending News"),
    onboardingmodel(image: 'Assets/images/onboarding2.png', title: "React, Save & Share News"),
    onboardingmodel(image: 'Assets/images/onboarding3.png', title: "Videos & Live News From YouTube "),
    onboardingmodel(image: 'Assets/images/onboarding4.png', title: "Browse News From Variety Of Categories"),


  ];
  PageController contoller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                    controller: contoller,
                    itemCount: list.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context,i){
                      return Column(
                        children: [
                          SizedBox(height: 58,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [

                              Text("Skip",textAlign:TextAlign.right,style: TextStyle(fontFamily: 'poppins',fontSize: 14,fontWeight: FontWeight.w700),),
                            ],
                          ),
                          Image.asset(list[i].image,height: 285,width: 246),
                          SizedBox(height:50 ,),
                          Text(list[i].title,
                            style: TextStyle(fontSize: 24,color: Colors.black,fontWeight: FontWeight.w700,fontFamily: 'poppins',),)
                        ],
                      );
                    }),
              ),

              SmoothPageIndicator(
                  controller: contoller,  // PageController
                  count:  list.length,
                  effect:  ExpandingDotsEffect(
                    dotHeight:6,
                    dotWidth:6,
                  ),  // your preferred effect
                  onDotClicked: (index){
                  }
              ),
              SizedBox(height: 50,),
              SizedBox(
                height: 60,
                width: 320,
                child: ElevatedButton(onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => signup()),
                  );
                },
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF27272E),),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Icon(Icons.mail,color: Colors.white,),

                    SizedBox(width: 15,),
                    Text("Continue with Email",style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w600,fontFamily: 'poppins',color: Colors.white),),



                  ],
                )
                ),
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  OutlinedButton(onPressed: (){},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Color(0xFFC4C4C4), ),
                    ),
                    child: Image.asset('Assets/images/facebook.png',height: 36,width: 36,),),
                  OutlinedButton(onPressed: (){},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Color(0xFFC4C4C4), ),
                    ),

                    child: Image.asset('Assets/images/google.png',height: 36,width: 36,),),
                 OutlinedButton(onPressed: (){},
                   style: OutlinedButton.styleFrom(
                     side: BorderSide(color: Color(0xFFC4C4C4), ),
                   ),
                    child: Image.asset('Assets/images/twitter.png',height: 36,width: 36,),),
                ],
              ),
              SizedBox(height: 30,),
              
            ],
          ),
      ),

    );
  }
}
