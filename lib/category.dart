import 'package:flutter/material.dart';
import 'package:newzler/Models/dynamic_account.dart';

class category extends StatefulWidget {
  const category({super.key});

  @override
  State<category> createState() => _categoryState();
}

class _categoryState extends State<category> {
  @override
  List<int> SelectedIndex=[];


  List<category_page> more = [
    category_page(image: 'Assets/images/category.png', title: "All", icon: Icons.star_border),
    category_page(image: 'Assets/images/weather.png', title: "Weather", icon: Icons.star_border),
    category_page(image: 'Assets/images/business.png', title: "Business", icon: Icons.star_border),
    category_page(image: 'Assets/images/entmt.png', title: "Entmt", icon: Icons.star_border),
    category_page(image: 'Assets/images/general.png', title: "General", icon: Icons.star_border),
    category_page(image: 'Assets/images/health.png', title: "Health", icon: Icons.star_border),
    category_page(image: 'Assets/images/lifestyle.png', title: "Lifestyle", icon: Icons.star_border),
    category_page(image: 'Assets/images/science.png', title: "Science", icon: Icons.star_border),
    category_page(image: 'Assets/images/sport.png', title: "Sports", icon: Icons.star_border),
    category_page(image: 'Assets/images/tech.png', title: "Tech", icon: Icons.star_border),
    category_page(image: 'Assets/images/world.png', title: "World", icon: Icons.star_border),
    category_page(image: 'Assets/images/food.png', title: "Food", icon: Icons.star_border),
    category_page(image: 'Assets/images/travel.png', title: "Travel", icon: Icons.star_border),
    category_page(image: 'Assets/images/gaming.png', title: "Gaming", icon: Icons.star_border),
    category_page(image: 'Assets/images/agriculture.png', title: "Agriculture", icon: Icons.star_border),
    category_page(image: 'Assets/images/weird.png', title: "Weird", icon: Icons.star_border),

  ];


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back_ios),),
        title: Text("My Category ",style: TextStyle(fontFamily: 'poppines',fontWeight: FontWeight.w600,fontSize: 16),),
        centerTitle: true,

      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Customize “My News” category', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'poppins',),),


            Expanded(
              child: GridView.builder(
                itemCount: more.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 2,  //column
                    mainAxisSpacing: 2,
                    childAspectRatio: 2.5
                  ), itemBuilder:(context,i)
              {
                return ListTile(
                  leading: Image.asset(more[i].image, width: 20, height: 20,color: SelectedIndex.contains(i) ? Colors.blue : Colors.black,),
                  title: Text(more[i].title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, fontFamily: 'poppins',color: SelectedIndex.contains(i) ? Colors.blue : Colors.black,),),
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
              
              }),
            ),
          ],
        ),
      ),
    );
  }
}
