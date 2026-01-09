import 'package:flutter/material.dart';

class more_model {
  final String image;
  final String title;
  final Widget? page;

  more_model(this.image, this.title, [this.page]);
}

class notification_page{
  final String title;
  bool isSwitchOn;

  notification_page({required this.title,this.isSwitchOn = false});
}

class theme_page{
  final String title;
  final IconData? icon;

  theme_page({required this.title, required this.icon});

}

class publisher_page{
  final String image;
  final String title;
  final IconData? icon;

  publisher_page({required this.image, required this.title, required this.icon});
}

class category_page{
  final String image;
  final String title;
  final IconData? icon;

  category_page({required this.image, required this.title, required this.icon});
}

class account_setting_page{
  final String title;
  final Widget? page;
  final bool isicon;

  account_setting_page({required this.title, this.page,this.isicon = false,});
}

class bookmark_page{
  final String image;
  final String title;
  final String subtitle;

  bookmark_page({required this.image, required this.title, required this.subtitle});
}

class search_page{
  final String title;

  search_page({required this.title});
}
class trending_page{
  final String image1;
  final String image2;
  final String title;
  final String subtitle;

  trending_page({required this.image1, required this.image2, required this.title, required this.subtitle});
}

class video_page{
  final String image1;
  final String image2;
  final String title;
  final String subtitle;

  video_page({required this.image1, required this.image2,required this.title, required this.subtitle});
}