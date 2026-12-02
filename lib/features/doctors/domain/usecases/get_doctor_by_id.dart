import '../../../../core/result/result.dart';
import '../entities/doctor.dart';
import '../repositories/doctor_repository.dart';

class GetDoctorById {
  const GetDoctorById(this._repository);
  final DoctorRepository _repository;

  Future<Result<Doctor>> call(int id) => _repository.getDoctorById(id);
}
