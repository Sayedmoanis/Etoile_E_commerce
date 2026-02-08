import 'failures.dart';

String mapFailureToMessage(Failure failure) {
  switch (failure.runtimeType) {
    case ServerFailure:
      return 'Server error. Please try again later.';
    case EmptyCacheFailure:
      return 'No cached data available.';
    case OfflineFailure:
      return 'No internet connection. Please check your network.';
    default:
      return "Unexpected Error , Please try again later .";
  }
}
