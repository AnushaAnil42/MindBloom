import 'package:flutter/material.dart';

  //build the main header text
  Widget buildHeaderText(FontWeight weight, double fontSize, String text){
      return Text(
        text,
        textAlign: TextAlign.left,
        style: TextStyle( fontFamily: 'Poppins', fontSize: fontSize, fontWeight: weight),
      );
  }

  // build check mark for current theme
  Widget buildSelectedIcon(){
   return Align(
    alignment: Alignment.topRight,
     child: Padding(
       padding: const EdgeInsets.only(right: 8, top: 10),
       child: Icon(Icons.check_circle, color: Colors.white,),
     ),
   );
  }

    // build theme name
  Widget buildThemename( String themeName) {
    return Positioned(
      left: 14, right: 14, bottom: 14,
        child: Text(
          themeName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
      )));
   }

    //build image card
  Widget buildImageCard( String imgurl, String themeName, String themeid, String? currentThemeid ) {
   return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
           buildImg(imgurl),
           buildCardStyle(),
           currentThemeid ==  themeid ? buildSelectedIcon() : Container(),
           buildThemename(themeName)
            ]),
        );
  } 


  //build Theme cover image
  Widget buildImg( String img) {
    return Positioned.fill(
        child: Image.asset(
            img,fit: BoxFit.cover,
        ));
  }


  // build Gradient Overlay for card
  Widget buildCardStyle() {
    return Positioned.fill(
        child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Colors.black.withOpacity(0.65),
              Colors.transparent,
            ],
          ))));
  }