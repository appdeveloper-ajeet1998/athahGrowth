import 'package:shared_preferences/shared_preferences.dart';

class MyPreferences {
  static Future<void> saveUserDetails({
    required String userId,
    required String name,
    required String mobile,
    required String token,
    required String referral,
    required String role,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', userId);
    await prefs.setString('name', name);
    await prefs.setString('mobile', mobile);
    await prefs.setString('token', token);
    await prefs.setString('referral', referral);
    await prefs.setString('role', role);
  }

  static Future<Map<String, String?>> getUserDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return {
      'userId': prefs.getString('userId'),
      'name': prefs.getString('name'),
      'mobile': prefs.getString('mobile'),
      'token': prefs.getString('token'),
      'referral': prefs.getString('referral'),
      'role': prefs.getString('role'),
    };
  }

  static Future<void> clearUserDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  static Future<void> saveLanguage(String language) async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    await prefs.setString("language", language);

  }

  static Future<String?> getLanguage() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    return prefs.getString("language");

  }

}



/*void fetchUserDetails() async {
  Map<String, String?> user = await UserPreferences.getUserDetails();
  print("User Name: ${user['name']}");
  print("User Email: ${user['email']}");
}*/

/*void logout() async {
  await UserPreferences.clearUserDetails();
  print("User logged out, preferences cleared.");
}*/