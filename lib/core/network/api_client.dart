import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../constants/api_constants.dart';
import '../error/exceptions.dart';

class ApiClient {
  ApiClient(this._client);
  final http.Client _client;

  Future<dynamic> get(String path) async {
    try {
      final response = await _client
          .get(Uri.parse('${ApiConstants.baseUrl}$path'))
          .timeout(ApiConstants.requestTimeout);
      return _decode(response, acceptedCodes: const {200});
    } on TimeoutException {
      throw const NetworkException('Timpul de așteptare a expirat.');
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException catch (error) {
      throw NetworkException(error.message);
    }
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    try {
      final response = await _client
          .post(
            Uri.parse('${ApiConstants.baseUrl}$path'),
            headers: const {
              'Accept': 'application/json',
              'Content-Type': 'application/json; charset=UTF-8',
            },
            body: jsonEncode(body),
          )
          .timeout(ApiConstants.requestTimeout);
      return _decode(response, acceptedCodes: const {200, 201});
    } on TimeoutException {
      throw const NetworkException('Timpul de așteptare a expirat.');
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException catch (error) {
      throw NetworkException(error.message);
    }
  }

  dynamic _decode(http.Response response, {required Set<int> acceptedCodes}) {
    if (!acceptedCodes.contains(response.statusCode)) {
      throw ServerException(
        'Serverul a răspuns cu codul ${response.statusCode}.',
        statusCode: response.statusCode,
      );
    }
    try {
      return jsonDecode(response.body);
    } on FormatException {
      throw const ParsingException();
    }
  }
}
