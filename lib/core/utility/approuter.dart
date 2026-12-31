import 'package:flutter/material.dart';
import 'package:mind_bloom/core/constants/constants.dart';
import 'package:mind_bloom/feature/favorites/presentation/favorite.dart';
import 'package:mind_bloom/feature/affirmations/presentation/homesscreen.dart';

class Approuter {
 
final RouteObserver<PageRoute>  routeObserver;
Approuter() : routeObserver = RouteObserver<PageRoute>();

Route<dynamic> getRoute(RouteSettings router) {

  switch(router.name){
    case  Constants.home :
          return _buildRoute( router, Homesscreen());
    case Constants.favorites :
          return _buildRoute( router, SavedList());

    default : return _buildRoute( router, Homesscreen());
  }
 }

  MaterialPageRoute _buildRoute( RouteSettings setting ,  Widget page  ){
    return MaterialPageRoute(
      settings: setting ,
      builder: (ctx) => page );
  }
}