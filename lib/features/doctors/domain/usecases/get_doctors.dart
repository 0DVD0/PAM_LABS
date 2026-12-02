import '../../../../core/result/result.dart';
import '../entities/doctor.dart';
import '../repositories/doctor_repository.dart';

class GetDoctors {
  const GetDoctors(this._repository);
  final DoctorRepository _repository;

  Future<Result<List<Doctor>>> call() => _repository.getDoctors();
}
