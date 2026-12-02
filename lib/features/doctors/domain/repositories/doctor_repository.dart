import '../../../../core/result/result.dart';
import '../entities/doctor.dart';

abstract interface class DoctorRepository {
  Future<Result<List<Doctor>>> getDoctors();
  Future<Result<Doctor>> getDoctorById(int id);
}
