import 'package:flutter/material.dart';
import 'package:service_client/app/shop/shop_screen.dart';
import 'package:service_client/app/search/search_screen.dart';
import 'package:service_client/app/favs/favs_screen.dart';
import 'package:service_client/app/card/card_screen.dart';
import 'package:service_client/app/profile/profile_screen.dart';

class UserPages {
  static final List<Widget> screens = [
    ShopScreen(),
    SearchScreen(),
    FavsScreen(), // fixed name
    CardScreen(),
    ProfileScreen(),
  ];
}
