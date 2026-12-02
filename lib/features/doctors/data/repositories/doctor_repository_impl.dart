import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/doctor.dart';
import '../../domain/repositories/doctor_repository.dart';
import '../datasources/doctor_remote_data_source.dart';

class DoctorRepositoryImpl implements DoctorRepository {
  const DoctorRepositoryImpl(this._remoteDataSource);
  final DoctorRemoteDataSource _remoteDataSource;

  @override
  Future<Result<List<Doctor>>> getDoctors() =>
      _guard(() => _remoteDataSource.getDoctors());

  @override
  Future<Result<Doctor>> getDoctorById(int id) =>
      _guard(() => _remoteDataSource.getDoctorById(id));

  Future<Result<T>> _guard<T>(Future<T> Function() request) async {
    try {
      return Success(await request());
    } on NetworkException catch (error) {
      return Error(NetworkFailure(error.message));
    } on ServerException catch (error) {
      return Error(ServerFailure(error.message, statusCode: error.statusCode));
    } on ParsingException catch (error) {
      return Error(ParsingFailure(error.message));
    } catch (_) {
      return const Error(UnknownFailure('A apărut o eroare necunoscută.'));
    }
  }
}
