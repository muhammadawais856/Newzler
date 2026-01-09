import 'package:flutter/material.dart';
import 'package:newzler/profile.dart';

class textfield_country extends StatefulWidget {
  const textfield_country({super.key});

  @override
  State<textfield_country> createState() => _textfield_countryState();
}

class _textfield_countryState extends State<textfield_country> {
  @override
  String? selectedCountry;
  List<String> countrys = ["Pakistan", "India", 'China', 'Japan', 'South Korea', 'Indonesia', 'Thailand', 'Vietnam', 'Malaysia', 'Philippines'];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: GestureDetector(
              onTap: (){ Navigator.pop(context);},
              child: Image.asset('Assets/images/arrow.png',height: 32,width: 32,fit: BoxFit.contain,)),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('Assets/images/close.png',height: 32,width: 32,),
          )
        ],

      ),

      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Your country",
              style: TextStyle(fontSize: 32,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
            SizedBox(height: 30,),
            Text("YOUR COUNTRY",
              style: TextStyle(fontSize: 10,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
            SizedBox(height: 10,),

            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                label: Text("Country",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),

              ),
              items: countrys.map((country) => DropdownMenuItem(
                value: country,
                child: Text(country),)).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCountry = value;
                });
              },

            ),
            SizedBox(height: 50,),

            SizedBox(
              height: 60,
              width: 320,
              child: ElevatedButton(onPressed: (){

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => profile()),
                );
              },
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF209CEE),),
                child: Text("Update",
                  style: TextStyle(fontSize: 18,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.white),),
              ),

            ),
          ],
        ),
      ),
    );
  }
}
