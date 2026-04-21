import 'exeptions.dart';
import 'failures.dart';

class ErrorHandler {
  static Failure handle(Exception exception) {
    if (exception is ServerException) {
      return ServerFailure(exception.message);
    } else if (exception is CacheException) {
      return CacheFailure(exception.message);
    } else if (exception is NetworkException) {
      return NetworkFailure(exception.message);
    } else if (exception is AuthException) {
      return AuthFailure(exception.message);
    } else {
      return UnexpectedFailure('Something went wrong. Please try again later.');
    }
  }
}
