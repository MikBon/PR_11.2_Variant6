import '../../core/storage/token_storage.dart';

class AuthService {

  Future<bool> login(String email, String password) async {

    try {

      // імітація запиту до сервера
      await Future.delayed(const Duration(seconds: 1));

      // збереження JWT
      await TokenStorage.saveToken("demo_jwt_token_123");

      print("JWT token saved");

      return true;

    } catch (e) {

      print("Login error: $e");

      return false;
    }
  }

  Future<void> logout() async {
    await TokenStorage.clearToken();
  }

}