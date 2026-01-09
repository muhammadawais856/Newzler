import 'package:flutter/material.dart';
import 'package:newzler/language.dart';

import 'Models/dynamic_language.dart';

class language_select extends StatefulWidget {
  const language_select({super.key});

  @override
  State<language_select> createState() => _language_selectState();
}

class _language_selectState extends State<language_select> {
  TextEditingController Controller = TextEditingController();
  int selectedIndex = -1; // Tracks the selected language

  List<languagemodel> lang = [
    languagemodel(title: "English"),
    languagemodel(title: "বাংলা"),
    languagemodel(title: "ગુજરાતી"),
    languagemodel(title: "ಕನ್ನಡ"),
    languagemodel(title: "বাংলা"),
    languagemodel(title: "മലയാളം"),
    languagemodel(title: "मराठी"),
    languagemodel(title: "தமிழ்"),
    languagemodel(title: "తెలుగు"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text(
          "My Language",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'poppins',
            color: Colors.black,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              height: 40,
              width: 77,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => language()),
                  );

                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF209CEE),
                ),
                child: Text("Done",
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, fontFamily: 'poppins', color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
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
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: lang.length,
                itemBuilder: (context, i) {
                  return ListTile(
                    title: Text(
                      lang[i].title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'poppins',
                        color: selectedIndex == i ? Colors.blue : Colors.black,
                      ),
                    ),
                    trailing: Icon(
                      Icons.check_circle_outline_rounded,
                      color: selectedIndex == i ? Colors.blue : Colors.grey,
                    ),
                    onTap: () {
                      setState(() {
                        selectedIndex = i;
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
