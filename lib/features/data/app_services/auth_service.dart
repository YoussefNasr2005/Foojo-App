import 'package:foojo_app/features/data/SecureStorage/secure_storage.dart';

class AuthService {
  static String? email;

  static Future<void> init() async {
    email = await SecureStorage.getEmail();
  }
  static bool get isLoggedIn => email != null && email!.isNotEmpty;
}

