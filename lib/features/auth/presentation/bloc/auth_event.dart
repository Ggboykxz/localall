part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class CheckAuthStatus extends AuthEvent {}

class SignInWithEmail extends AuthEvent {
  final String email;
  final String password;

  const SignInWithEmail({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class SignUpWithEmail extends AuthEvent {
  final String email;
  final String password;
  final String name;

  const SignUpWithEmail({
    required this.email,
    required this.password,
    required this.name,
  });

  @override
  List<Object?> get props => [email, password, name];
}

class SignInWithPhone extends AuthEvent {
  final String phone;
  final String code;

  const SignInWithPhone({required this.phone, required this.code});

  @override
  List<Object?> get props => [phone, code];
}

class SignOut extends AuthEvent {}

class ResetPassword extends AuthEvent {
  final String email;

  const ResetPassword({required this.email});

  @override
  List<Object?> get props => [email];
}

class UpdateProfile extends AuthEvent {
  final User user;

  const UpdateProfile({required this.user});

  @override
  List<Object?> get props => [user];
}

class SendPhoneCode extends AuthEvent {
  final String phone;

  const SendPhoneCode({required this.phone});

  @override
  List<Object?> get props => [phone];
}