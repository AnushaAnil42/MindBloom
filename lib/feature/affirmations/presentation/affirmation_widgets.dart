import 'package:flutter/material.dart';
import 'package:mind_bloom/core/constants/constants.dart';

Widget buildQuote(String? quote) {
  return Wrap(
    runAlignment: WrapAlignment.center,
    alignment: WrapAlignment.center,
    verticalDirection: VerticalDirection.up,
    children: [
      Icon(Icons.format_quote, color: Colors.white,),
      Padding(
        padding:  EdgeInsets.only( left: 12.0, right: 12),
        child: Text(quote ?? Constants.defaultQuote,
        textAlign: TextAlign.center, style: TextStyle(fontSize: 22, color: Colors.white,   fontFamily: 'Poppins', fontWeight: FontWeight.w700,),),),
        Icon(Icons.format_quote, color: Colors.white,),
      ],
    );
  }