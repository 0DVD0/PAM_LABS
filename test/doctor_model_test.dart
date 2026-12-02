import 'package:flutter_test/flutter_test.dart';
import 'package:lab_4/features/doctors/data/models/doctor_model.dart';

void main() {
  test('DoctorModel deserializează răspunsul JSON', () {
    final model = DoctorModel.fromJson({
      'id': 1,
      'name': 'Leanne Graham',
      'email': 'leanne@example.com',
      'phone': '123',
      'address': {'city': 'Chisinau'},
      'company': {'name': 'Health Clinic'},
    });

    expect(model.id, 1);
    expect(model.name, 'Dr. Leanne Graham');
    expect(model.city, 'Chisinau');
    expect(model.clinic, 'Health Clinic');
  });
}
