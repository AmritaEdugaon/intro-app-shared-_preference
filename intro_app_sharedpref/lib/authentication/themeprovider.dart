import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Themeprovider with ChangeNotifier{
bool _isDark=false;
bool get isDark=>_isDark;

themeLoder(){
  _loadMyThemeSharedPrefs();
}
toogleTheme(){
  _isDark=!_isDark;
   _saveThemeSharedPrefs();
   notifyListeners();
}
Future<void>_loadMyThemeSharedPrefs()async{
  final prefs= await SharedPreferences.getInstance();
  _isDark =prefs.getBool("isDarkKey")??false;
  notifyListeners();
}
Future<void>_saveThemeSharedPrefs()async{
  final prefs=await SharedPreferences.getInstance();
  prefs.setBool("isDarkKey", _isDark);
   notifyListeners();
}

}