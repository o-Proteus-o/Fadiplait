abstract class Failure {}

class AuthFailure extends Failure {
  final String message;

  AuthFailure(this.message);
}

class ServerFailure extends Failure {}
