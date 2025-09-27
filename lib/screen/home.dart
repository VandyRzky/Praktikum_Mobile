

import 'package:flutter/material.dart';
import 'package:wireframe/components/bottom_navigation.dart';
import 'package:wireframe/components/search_bar.dart';
import 'package:wireframe/screen/home_body.dart';

class Beranda extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SearchBarApp(),
      body: HomeBody(),
      bottomNavigationBar: BottomNavigation(),
    );
  }


}