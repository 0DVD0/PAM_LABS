import 'package:flutter_test/flutter_test.dart';
import 'package:lab_4/core/error/failure.dart';
import 'package:lab_4/core/result/result.dart';
import 'package:lab_4/features/doctors/domain/entities/doctor.dart';
import 'package:lab_4/features/doctors/domain/repositories/doctor_repository.dart';
import 'package:lab_4/features/doctors/domain/usecases/get_doctors.dart';
import 'package:lab_4/features/doctors/presentation/cubit/doctors_cubit.dart';
import 'package:lab_4/features/doctors/presentation/cubit/doctors_state.dart';

const doctor = Doctor(
  id: 1,
  name: 'Dr. Test',
  specialty: 'Dentist',
  email: 'test@example.com',
  phone: '123',
  city: 'Chisinau',
  clinic: 'Test Clinic',
  imageAsset: 'lib/img/near_doc_1.jpg',
  price: 100,
);

class FakeDoctorRepository implements DoctorRepository {
  FakeDoctorRepository(this.result);
  final Result<List<Doctor>> result;

  @override
  Future<Result<List<Doctor>>> getDoctors() async => result;

  @override
  Future<Result<Doctor>> getDoctorById(int id) async => const Success(doctor);
}

void main() {
  test('emite Loading și Success pentru date valide', () async {
    final cubit = DoctorsCubit(
      GetDoctors(FakeDoctorRepository(const Success([doctor]))),
    );
    final expectation = expectLater(
      cubit.stream,
      emitsInOrder([isA<DoctorsLoading>(), isA<DoctorsSuccess>()]),
    );

    await cubit.loadDoctors();
    await expectation;

    await cubit.close();
  });

  test('emite Error când repository întoarce Failure', () async {
    final cubit = DoctorsCubit(
      GetDoctors(
        FakeDoctorRepository(const Error(NetworkFailure('Fără internet'))),
      ),
    );
    await cubit.loadDoctors();
    expect(cubit.state, const DoctorsError('Fără internet'));
    await cubit.close();
  });
}
