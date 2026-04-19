import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> signInWithEmail(String email, String password);
  Future<User> signUpWithEmail(String email, String password, String name);
  Future<User> signInWithPhone(String phone, String verificationCode);
  Future<void> signOut();
  Future<User?> getCurrentUser();
  Future<bool> isLoggedIn();
  Future<void> resetPassword(String email);
  Future<void> updateProfile(User user);
  Future<void> verifyPhone(String phone);
  Future<String> sendVerificationCode(String phone);
}