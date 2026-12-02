import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../domain/medical_repository.dart';
import '../domain/models/app_data.dart';
import '../domain/models/saved_appointment.dart';

class MedicalHttpRepository implements MedicalRepository {
  MedicalHttpRepository(this.client, this.baseUrl);

  final http.Client client;
  final String baseUrl;
  static const _timeout = Duration(seconds: 4);

  @override
  Future<AppData> getMedicalData() async {
    try {
      final response = await client
          .get(Uri.parse('$baseUrl/medical'))
          .timeout(_timeout);
      if (response.statusCode == 200) {
        return AppData.fromJson(
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>,
        );
      }
    } on Exception {
      // The bundled snapshot keeps the original screens usable offline.
    }
    final snapshot = await rootBundle.loadString(
      'assets/data/medical_data.json',
    );
    return AppData.fromJson(jsonDecode(snapshot) as Map<String, dynamic>);
  }

  @override
  Future<List<SavedAppointment>> getAppointments() async {
    final response = await client
        .get(Uri.parse('$baseUrl/appointments'))
        .timeout(_timeout);
    if (response.statusCode != 200) {
      throw StateError(
        'Could not load appointments (HTTP ${response.statusCode}).',
      );
    }
    final records =
        jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
    return records
        .map((record) {
          final json = record as Map<String, dynamic>;
          return SavedAppointment(
            id: json['id'] as int,
            doctorId: json['doctorId'] as String,
            dateId: json['dateId'] as String,
            hourId: json['hourId'] as String,
          );
        })
        .toList(growable: false);
  }

  @override
  Future<void> bookAppointment(
    String doctorId,
    String dateId,
    String hourId,
  ) async {
    final response = await client
        .post(
          Uri.parse('$baseUrl/appointments'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'doctorId': doctorId,
            'dateId': dateId,
            'hourId': hourId,
          }),
        )
        .timeout(_timeout);
    if (response.statusCode != 201) {
      throw StateError('Booking failed (HTTP ${response.statusCode}).');
    }
  }
}
