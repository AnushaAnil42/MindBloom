import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mind_bloom/feature/themes/data/themes_model.dart';

class ThemesService {
  
  //get list of themes from json
  Future<List<ThemeModel>> loadThemesList() async {

    final String response = await rootBundle.loadString('assets/data/theme.json');
    final data = json.decode(response);

    List themesList = data['themes'];
    return themesList.map((themes) => ThemeModel.fromJson(themes)).toList();

   }
}
