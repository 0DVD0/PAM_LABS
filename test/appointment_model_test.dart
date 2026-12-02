import 'package:flutter_test/flutter_test.dart';
import 'package:lab_4/features/appointments/data/models/appointment_model.dart';

void main() {
  test('AppointmentModel serializează și deserializează JSON', () {
    const model = AppointmentModel(
      doctorId: 2,
      patientName: 'Ion Popescu',
      date: '2026-12-04',
      time: '11:00',
      notes: 'Control',
    );
    final json = model.toJson();
    final restored = AppointmentModel.fromJson({...json, 'id': 101});

    expect(json['userId'], 2);
    expect(restored.id, 101);
    expect(restored.patientName, 'Ion Popescu');
  });
}
