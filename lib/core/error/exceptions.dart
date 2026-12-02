class NetworkException implements Exception {
  const NetworkException([this.message = 'Nu există conexiune la internet.']);
  final String message;
}

class ServerException implements Exception {
  const ServerException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;
}

class ParsingException implements Exception {
  const ParsingException([this.message = 'Răspunsul serverului este invalid.']);
  final String message;
}
