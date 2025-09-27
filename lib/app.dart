

import 'package:flutter/material.dart';
import 'package:wireframe/screen/home.dart';

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // Return MaterialApp sebagai root aplikasi
    return MaterialApp(
      title: 'GoTravel',
      home: Beranda(),
    );
  }
}