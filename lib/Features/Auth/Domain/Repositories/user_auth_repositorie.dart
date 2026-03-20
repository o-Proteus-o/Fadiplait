import 'package:dartz/dartz.dart';
import 'package:fadiplait/Core/Errors/failure.dart';
import 'package:fadiplait/Features/Auth/Domain/Entity/user_number.dart';

abstract class AuthRepository {
  /// Send OTP to phone number
  Future<Either<Failure, AppUser>> sendOtp({
    required String phone,
    required void Function(String verificationId) onCodeSent,
    required void Function(String error) onError,
  });

  /// Verify OTP and sign in
  Future<Either<Failure, AppUser>> verifyOtp({
    required String verificationId,
    required String smsCode,
  });

  /// Get current user id
  String? get currentUserId;

  /// Sign out
  Future<void> signOut();
}
