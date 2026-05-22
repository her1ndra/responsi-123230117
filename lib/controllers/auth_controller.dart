import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  static const String _keyIsLoggedIn = 'isLoggedIn';
  static const String _keyUsername = 'username';

  static const String _nim = '123230117';

  final RxBool isLoggedIn = false.obs;
  final RxString username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool(_keyIsLoggedIn) ?? false;
    username.value = prefs.getString(_keyUsername) ?? '';
  }

  Future<String?> login(String inputUsername, String inputPassword) async {
    if (inputUsername.length < 5) {
      return 'Username minimal 5 karakter';
    }
    if (inputPassword != _nim) {
      return 'Password harus NIM kamu';
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, true);
    await prefs.setString(_keyUsername, inputUsername);
    isLoggedIn.value = true;
    username.value = inputUsername;
    return null;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, false);
    await prefs.remove(_keyUsername);
    isLoggedIn.value = false;
    username.value = '';
  }
}
