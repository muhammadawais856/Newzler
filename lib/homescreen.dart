import 'package:flutter/material.dart';
import 'package:newzler/onboarding.dart';

class homescreen extends StatefulWidget {
  const homescreen({super.key});

  @override
  State<homescreen> createState() => _homescreenState();
}

class _homescreenState extends State<homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 80,),
              Center(child: Image.asset('Assets/images/first.png',height: 380,width: 280,)),
              Text('Discover Daily News',style: TextStyle(fontSize: 14,color: Color(0xFF209CEE),),),
              SizedBox(height: 5,),
              Text('We bring you closer to the news.',style: TextStyle(fontSize: 40,fontWeight: FontWeight.w700,fontFamily: 'poppins'),),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => onboardingview()),
                );

              },
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF209CEE),),
                  child: Text("Get Started",style: TextStyle(color: Colors.white),))

            ],
          ),
      ),


    );
  }
}
