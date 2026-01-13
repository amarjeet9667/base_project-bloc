import 'failures.dart';
import 'error_messages.dart';

class ErrorMapper {
  static String map(Failure failure) {
    if (failure is NetworkFailure) {
      return ErrorMessages.noInternet;
    }
    return failure.message.isEmpty ? ErrorMessages.unknown : failure.message;
  }
}
