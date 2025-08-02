import 'package:shared_preferences/shared_preferences.dart';

class Cache {
  static late final SharedPreferences prefs;

  static init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static write(String key,bool value) async {
    await prefs.setBool(key, value);
  }

  static dynamic read(String key){
    final bool? data = prefs.getBool(key);
    return data;
  }

}