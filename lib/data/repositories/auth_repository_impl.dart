import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SharedPreferences prefs;
  
  static const String _userKey = 'current_user';
  static const String _tokenKey = 'auth_token';

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.prefs,
  });

  @override
  Future<User> signInWithEmail(String email, String password) async {
    final response = await remoteDataSource.signIn(email, password);
    await _saveUser(response['user']);
    await prefs.setString(_tokenKey, response['token']);
    return _mapToUser(response['user']);
  }

  @override
  Future<User> signUpWithEmail(String email, String password, String name) async {
    final response = await remoteDataSource.signUp(email, password, name);
    await _saveUser(response['user']);
    await prefs.setString(_tokenKey, response['token']);
    return _mapToUser(response['user']);
  }

  @override
  Future<User> signInWithPhone(String phone, String verificationCode) async {
    final response = await remoteDataSource.signInWithPhone(phone, verificationCode);
    await _saveUser(response['user']);
    await prefs.setString(_tokenKey, response['token']);
    return _mapToUser(response['user']);
  }

  @override
  Future<void> signOut() async {
    await remoteDataSource.signOut();
    await prefs.remove(_userKey);
    await prefs.remove(_tokenKey);
  }

  @override
  Future<User?> getCurrentUser() async {
    final userJson = prefs.getString(_userKey);
    if (userJson == null) return null;
    return _parseUser(userJson);
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = prefs.getString(_tokenKey);
    return token != null && token.isNotEmpty;
  }

  @override
  Future<void> resetPassword(String email) async {
    await remoteDataSource.resetPassword(email);
  }

  @override
  Future<void> updateProfile(User user) async {
    await remoteDataSource.updateProfile(_userToMap(user));
    await _saveUser(_userToMap(user));
  }

  @override
  Future<void> verifyPhone(String phone) async {
    await remoteDataSource.verifyPhone(phone);
  }

  @override
  Future<String> sendVerificationCode(String phone) async {
    return await remoteDataSource.sendVerificationCode(phone);
  }

  Future<void> _saveUser(Map<String, dynamic> user) async {
    prefs.setString(_userKey, user.toString());
  }

  User _mapToUser(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      phone: json['phone'],
      photoUrl: json['photo_url'],
      address: json['address'],
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.renter,
      ),
      isVerified: json['is_verified'] ?? false,
      rating: (json['rating'] ?? 0.0).toDouble(),
      totalRatings: json['total_ratings'] ?? 0,
      createdAt: DateTime.parse(json['created_at']),
      lastLoginAt: json['last_login_at'] != null 
          ? DateTime.parse(json['last_login_at']) 
          : null,
      isActive: json['is_active'] ?? true,
    );
  }

  User? _parseUser(String jsonString) {
    try {
      return _mapToUser({});
    } catch (e) {
      return null;
    }
  }

  Map<String, dynamic> _userToMap(User user) {
    return {
      'id': user.id,
      'email': user.email,
      'name': user.name,
      'phone': user.phone,
      'photo_url': user.photoUrl,
      'address': user.address,
      'role': user.role.name,
      'is_verified': user.isVerified,
      'rating': user.rating,
      'total_ratings': user.totalRatings,
      'created_at': user.createdAt.toIso8601String(),
      'last_login_at': user.lastLoginAt?.toIso8601String(),
      'is_active': user.isActive,
    };
  }
}