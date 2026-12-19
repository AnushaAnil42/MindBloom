import 'package:flutter/material.dart';
import 'package:mind_bloom/core/constants/constants.dart';
import 'package:mind_bloom/core/utility/sharedpreferance.dart';
import 'package:mind_bloom/feature/themes/data/themes_model.dart';
import 'package:mind_bloom/feature/themes/data/themes_service.dart';

//TODO convert to inint app data that loads currnt theme id, then current quote
class Themeprovider extends ChangeNotifier {

  final ThemesService _themesService = ThemesService();

  String? _themeId;
  String? get curreThemeId => _themeId;

  List<ThemeModel>? _themes;
  List<ThemeModel>? get themeslist => _themes ;

  bool isloading = true;

 
  Themeprovider(){
    initThemeData();
  }
 

   ThemeModel? get currentTheme {

   if(themeslist == null) {
    return null;
   }

   return themeslist!.firstWhere(
      (t) => t.id == curreThemeId,
      orElse: () =>  themeslist!.first,
    );
  }
  
  // get currentThemeid, list of available themes
  Future<void> initThemeData() async {

    _themeId = await AppSharedPreference.getCurrentTheme() ?? Constants.defaultThemeId;
    _themes = await _themesService.loadThemesList();

    rearrangThemeList(); //reset themelist based on selection
  
    isloading = false;
    notifyListeners();

  }
  
  //set current selected theme
  Future<void> setTheme( String? id) async {

    _themeId = id ?? _themeId!;
    await AppSharedPreference.setSelectedTheme(_themeId);
    notifyListeners();
  }

  rearrangThemeList(){
  
    //rearrange theme based on selected theme
    if(_themes !=null) {

      List<ThemeModel>? newModel = [..._themes!]; //shallow copy
      int selectedThemeindex = _themes!.indexWhere((theme) => theme.id == _themeId);

       //no need to rearrange,already selected theme is in Ist pos
       if(selectedThemeindex != 0){
         _themes?.removeAt(selectedThemeindex);
         _themes?.insert(0, newModel[selectedThemeindex]);
       }
      }
  }
}