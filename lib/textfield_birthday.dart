import 'package:flutter/material.dart';
import 'package:newzler/profile.dart';

class textfield_birthday extends StatefulWidget {
  const textfield_birthday({super.key});

  @override
  State<textfield_birthday> createState() => _textfield_birthdayState();
}

class _textfield_birthdayState extends State<textfield_birthday> {
  @override
  String? selectedDate;
  String? selectedMonth;
  String? selectedYear;

  List<String> dates = List.generate(31, (index) => (index + 1).toString());
  List<String> months = List.generate(12, (index) => (index + 1).toString());
  List<String> years = List.generate(41, (index) => (1980 + index).toString());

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
            Text("Your birthday",
              style: TextStyle(fontSize: 32,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
            SizedBox(height: 30,),
            Text("YOUR BIRTHDAY",
              style: TextStyle(fontSize: 10,fontWeight:  FontWeight.w700,fontFamily: 'poppins',color: Colors.black),),
            SizedBox(height: 10,),

            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      label: Text("Date",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),

                    ),
                    items: dates.map((date) => DropdownMenuItem(
                      value: date,
                      child: Text(date),)).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedDate = value;
                      });
                    },

                  ),
                ),
                SizedBox(width: 15,),
                Expanded(
                  flex: 1,
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      label: Text("Date",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),

                    ),
                    items: months.map((month) => DropdownMenuItem(
                      value: month,
                      child: Text(month),)).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedMonth = value;
                      });
                    },

                  ),
                ),
                SizedBox(width: 15,),
                Expanded(
                  flex: 1,
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      label: Text("Date",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w700,fontSize: 10),),

                    ),
                    items: years.map((year) => DropdownMenuItem(
                      value: year,
                      child: Text(year),)).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedYear = value;
                      });
                    },

                  ),
                ),
              ],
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
