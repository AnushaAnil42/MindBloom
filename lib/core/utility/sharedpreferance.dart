import 'package:mind_bloom/core/constants/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSharedPreference {

  static Future<SharedPreferences> get _sharedPreference async => await SharedPreferences.getInstance();

  static Future<void> setSelectedTheme( String? id) async {

    id ?? Constants.defaultThemeId;
    final prefs = await _sharedPreference;
    prefs.setString('theme', id!);

  }
 
  static Future<String?> getCurrentTheme() async {

    final prefs = await _sharedPreference;
    return prefs.getString('theme');
  }
}