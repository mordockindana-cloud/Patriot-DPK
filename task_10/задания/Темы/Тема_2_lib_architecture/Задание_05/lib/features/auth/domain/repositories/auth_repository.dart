import '../entities/user.dart';

abstract interface class AuthRepository {
  Future<User> signIn(String email, String password);
}
