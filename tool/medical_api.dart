import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final source = File.fromUri(
    Platform.script.resolve('../assets/data/medical_data.json'),
  );
  final medical =
      jsonDecode(await source.readAsString()) as Map<String, dynamic>;
  final home = medical['homeScreen'] as Map<String, dynamic>;
  final details = medical['appointmentDetails'] as Map<String, dynamic>;
  final bookings = <Map<String, dynamic>>[];
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 8080);
  stdout.writeln('Medical API: http://127.0.0.1:8080');
  await for (final request in server) {
    final response = request.response;
    response.headers.contentType = ContentType.json;
    Object payload = {'message': 'Endpoint not found'};
    response.statusCode = HttpStatus.notFound;
    try {
      if (request.method == 'GET' && request.uri.path == '/medical') {
        response.statusCode = HttpStatus.ok;
        payload = medical;
      } else if (request.method == 'GET' &&
          request.uri.path == '/appointments') {
        response.statusCode = HttpStatus.ok;
        payload = bookings;
      } else if (request.method == 'POST' &&
          request.uri.path == '/appointments') {
        final input = jsonDecode(await utf8.decoder.bind(request).join());
        bool containsId(dynamic entries, Object? id) =>
            id is String && (entries as List).any((entry) => entry['id'] == id);
        if (input is Map<String, dynamic> &&
            containsId(home['nearbyDoctors'], input['doctorId']) &&
            containsId(details['date']['slots'], input['dateId']) &&
            containsId(details['workingHours']['slots'], input['hourId'])) {
          final booking = {
            'id': bookings.length + 1,
            'doctorId': input['doctorId'],
            'dateId': input['dateId'],
            'hourId': input['hourId'],
          };
          bookings.add(booking);
          response.statusCode = HttpStatus.created;
          payload = booking;
        } else {
          throw const FormatException('Invalid doctor, date or hour.');
        }
      }
    } on FormatException catch (error) {
      response.statusCode = HttpStatus.badRequest;
      payload = {'message': error.message};
    }
    response.write(jsonEncode(payload));
    await response.close();
  }
}
