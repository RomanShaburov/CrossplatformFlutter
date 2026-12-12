sealed class LoadException implements Exception {
  const LoadException();
}

final class NoConnectionException extends LoadException {
  const NoConnectionException();
}

final class LoadTimeoutException extends LoadException {
  const LoadTimeoutException();
}

final class ResponseLoadException extends LoadException {
  const ResponseLoadException();
}
