import 'package:fadiplait/Features/Auth/Domain/Entity/user_number.dart';
import 'package:fadiplait/Features/Auth/Domain/Repositories/user_auth_repositorie.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;

  AuthBloc(this._authRepository) : super(AuthInitial()) {
    on<SendOtpEvent>(_sendOtp);
    on<VerifyOtpEvent>(_verifyOtp);
  }

  Future<void> _sendOtp(SendOtpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    await _authRepository.sendOtp(
      phone: event.phone,
      onCodeSent: (verificationId) {
        emit(OtpSent(event.phone, verificationId));
      },
      onError: (error) {
        emit(AuthFailure(error));
      },
    );
  }

  Future<void> _verifyOtp(VerifyOtpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      await _authRepository.verifyOtp(
        verificationId: event.verificationId,
        smsCode: event.otp,
      );

      emit(AuthSuccess(AppUser(id: _authRepository.currentUserId!)));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}
