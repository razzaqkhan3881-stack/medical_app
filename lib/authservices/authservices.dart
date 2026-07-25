import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _userEmailKey = 'user_email';

  // Save login state and email
  Future<void> login(String email, String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', true);
    await prefs.setString('user_email', email);
    await prefs.setString(
      'user_role',
      role,
    ); // This tells the app if it's admin or user
  }

  // Check if user is logged in (used for Splash Screen)
  Future<bool> isUserLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<String?> getUserRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_role'); // Returns 'admin' or 'user'
  }

  // Get the saved email to show on Profile page
  Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userEmailKey);
  }

  // Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // Add this to your existing auth_service.dart
  Future<void> registerUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('registered_email', email);
    await prefs.setString('registered_password', password);
  }

  // Update your login check to verify against registered data
  Future<bool> verifyCredentials(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    String? savedEmail = prefs.getString('registered_email');
    String? savedPassword = prefs.getString('registered_password');

    return (email == savedEmail && password == savedPassword);
  }

  // Add this to your AuthService
  Future<bool> resetPassword(String email, String newPassword) async {
    final prefs = await SharedPreferences.getInstance();
    String? savedEmail = prefs.getString('reg_email');

    if (email == savedEmail) {
      await prefs.setString('reg_password', newPassword);
      return true; // Password updated
    }
    return false; // Email not found
  }
}
