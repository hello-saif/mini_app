// ignore_for_file: constant_identifier_names

class Failure implements Exception {
  const Failure(this.code, this.message);
  final int code;
  final String message;
  @override
  String toString() => message;
}

enum DataSource {
  DEFAULT;

  Failure getFailure() => const Failure(-1, 'Something went wrong');
}
