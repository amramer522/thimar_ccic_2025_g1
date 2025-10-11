import 'package:shared_preferences/shared_preferences.dart';

import '../../features/login/model.dart';

class CacheHelper {
  static late SharedPreferences _pref;

  static Future<void> init() async {
    _pref = await SharedPreferences.getInstance();
  }

  static set saveUserData(UserModel model) {
    _pref.setInt('id', model.id);
    _pref.setString('fullname', model.fullname);
    _pref.setString('phone', model.phone);
    _pref.setString('email', model.email);
    _pref.setString('image', model.image);
    _pref.setBool('is_ban', model.isBan);
    _pref.setBool('is_active', model.isActive);
    _pref.setInt('unread_notifications', model.unreadNotifications);
    _pref.setString('user_type', model.userType);
    _pref.setString('token', model.token);
    _pref.setString('city_id', model.city.id);
    _pref.setString('city_name', model.city.name);
  }


  static set isDark(bool value)=>_pref.setBool('isDark', value);

  static bool get isDark=>_pref.getBool('isDark')??false;


  static Future<void> logout() async {
    await _pref.clear();
  }

  static bool get isLoggedIn {
    final token = _pref.getString('token') ?? "";
    return token.isNotEmpty;
  }
}
