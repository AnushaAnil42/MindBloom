import 'package:mind_bloom/core/constants/constants.dart';
import 'package:mind_bloom/core/utility/sharedpreferance.dart';
import 'package:mind_bloom/feature/themes/data/themes_model.dart';
import 'package:mind_bloom/feature/themes/data/themes_service.dart';

class ThemeRepo {

final ThemesService _themesService = ThemesService();

Future<void> setThemeId( String? id) async {
   return  await AppSharedPreference.setSelectedTheme(id);
}

Future<String> getThemeId() async{
  return await AppSharedPreference.getCurrentTheme() ?? Constants.defaultThemeId;
}

 Future<List<ThemeModel>> loadThemesList() async {
   return await _themesService.loadThemesList();
 }
}