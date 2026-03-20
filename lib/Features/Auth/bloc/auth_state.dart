part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

class OtpSent extends AuthState {
  final String phone;
  final String verificationId;
  OtpSent(this.phone, this.verificationId);
}

final class AuthSuccess extends AuthState {
  final AppUser user;
  AuthSuccess(this.user);
}

final class AuthFailure extends AuthState {
  final String errMessage;
  AuthFailure(this.errMessage);
}
