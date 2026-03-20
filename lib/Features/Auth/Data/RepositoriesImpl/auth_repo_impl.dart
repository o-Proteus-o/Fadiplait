// import 'package:dartz/dartz.dart' show Either, Right;
// import 'package:fadiplait/Core/Errors/failure.dart';
// import 'package:fadiplait/Features/Auth/Domain/Entity/user_number.dart';
// import 'package:fadiplait/Features/Auth/Domain/Repositories/user_auth_repositorie.dart';

// import '../Service/auth_service.dart';

// class AuthRepositoryImpl implements AuthRepository {
//   final FirebasePhoneAuthService authService;

//   AuthRepositoryImpl(this.authService);

//   @override
//   Future<Either<Failure, AppUser>> sendOtp({
//     required String phone,
//     required void Function(String verificationId) onCodeSent,
//     required void Function(String error) onError,
//   }) async {
//     await authService.sendOtp(
//       phone: phone,
//       onCodeSent: (verificationId) {
//         onCodeSent(verificationId);
//       },
//       onError: onError,
//     );
//     return Right(AppUser(id: '', phone: ''));
//   }

//   @override
//   Future<Either<Failure, AppUser>> verifyOtp({
//     required String verificationId,
//     required String smsCode,
//   }) async {
//     await authService.verifyOtp(
//       verificationId: verificationId,
//       smsCode: smsCode,
//     );
//     return Right(AppUser(id: '', phone: ''));
//   }

//   @override
//   String? get currentUserId => authService.currentUserId;

//   @override
//   Future<void> signOut() async {
//     await authService.signOut();
//   }
// }
