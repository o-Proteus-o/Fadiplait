// import 'package:firebase_auth/firebase_auth.dart';

// class FirebasePhoneAuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   Future<void> sendOtp({
//     required String phone,
//     required void Function(String verificationId) onCodeSent,
//     required void Function(String error) onError,
//   }) async {
//     await _auth.verifyPhoneNumber(
//       phoneNumber: phone,
//       timeout: const Duration(seconds: 60),

//       verificationCompleted: (PhoneAuthCredential credential) async {
//         await _auth.signInWithCredential(credential);
//       },

//       verificationFailed: (FirebaseAuthException e) {
//         onError(e.message ?? 'Verification failed');
//       },

//       codeSent: (String verificationId, int? resendToken) {
//         onCodeSent(verificationId);
//       },

//       codeAutoRetrievalTimeout: (_) {},
//     );
//   }

//   Future<void> verifyOtp({
//     required String verificationId,
//     required String smsCode,
//   }) async {
//     final credential = PhoneAuthProvider.credential(
//       verificationId: verificationId,
//       smsCode: smsCode,
//     );

//     await _auth.signInWithCredential(credential);
//   }

//   String? get currentUserId => _auth.currentUser?.uid;

//   Future<void> signOut() async {
//     await _auth.signOut();
//   }
// }
