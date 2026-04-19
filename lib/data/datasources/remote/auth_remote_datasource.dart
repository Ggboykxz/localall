import 'package:dio/dio.dart';
import '../../domain/entities/user.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> signIn(String email, String password);
  Future<Map<String, dynamic>> signUp(String email, String password, String name);
  Future<Map<String, dynamic>> signInWithPhone(String phone, String code);
  Future<void> signOut();
  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> user);
  Future<void> resetPassword(String email);
  Future<void> verifyPhone(String phone);
  Future<String> sendVerificationCode(String phone);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<Map<String, dynamic>> signIn(String email, String password) async {
    try {
      final response = await dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> signUp(String email, String password, String name) async {
    try {
      final response = await dio.post('/auth/register', data: {
        'email': email,
        'password': password,
        'name': name,
      });
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> signInWithPhone(String phone, String code) async {
    try {
      final response = await dio.post('/auth/phone/verify', data: {
        'phone': phone,
        'code': code,
      });
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await dio.post('/auth/logout');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> user) async {
    try {
      final response = await dio.put('/users/profile', data: user);
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await dio.post('/auth/reset-password', data: {'email': email});
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> verifyPhone(String phone) async {
    try {
      await dio.post('/auth/phone/verify-init', data: {'phone': phone});
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<String> sendVerificationCode(String phone) async {
    try {
      final response = await dio.post('/auth/sms/send', data: {'phone': phone});
      return response.data['session_id'];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    if (e.response?.statusCode == 401) {
      return Exception('Email ou mot de passe incorrect');
    } else if (e.response?.statusCode == 422) {
      return Exception(e.response?.data['message'] ?? 'Données invalides');
    } else if (e.response?.statusCode == 409) {
      return Exception('Ce compte existe déjà');
    }
    return Exception('Erreur de connexion. Veuillez vérifier votre connexion.');
  }
}