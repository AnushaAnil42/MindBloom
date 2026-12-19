import 'package:flutter/material.dart';

class SizeConfig {

 static late double screenheight;
 static late double screenwidth;

 static void init( BuildContext context){

  screenheight = MediaQuery.of(context).size.height;
  screenwidth = MediaQuery.of(context).size.width;

 }
}
