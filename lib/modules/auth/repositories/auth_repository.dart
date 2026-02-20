import '../../../app/data/providers/base_client.dart';

class AuthRepository {
  final BaseClient _apiClient;

  AuthRepository(this._apiClient);

  Future<dynamic> login(String email, String password) async {
    // Helper to simulate API call
    return await _apiClient.postSafe('/login', {
      'email': email,
      'password': password,
    });
  }
}
