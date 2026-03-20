import 'package:fadiplait/Features/Auth/Domain/Entity/user_number.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AppUserModel extends AppUser {
  const AppUserModel({required super.id, required super.phone});

  factory AppUserModel.fromSupabase(User json) {
    return AppUserModel(id: json.uid, phone: json.phoneNumber);
  }

  Map<String, dynamic> toSupabase() {
    return {'id': id, 'phone': phone};
  }
}
