import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/repositories/appointment_repository.dart';
import '../datasources/appointment_remote_data_source.dart';
import '../models/appointment_model.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
  const AppointmentRepositoryImpl(this._remoteDataSource);
  final AppointmentRemoteDataSource _remoteDataSource;

  @override
  Future<Result<Appointment>> createAppointment(Appointment appointment) async {
    try {
      final model = AppointmentModel.fromEntity(appointment);
      return Success(await _remoteDataSource.createAppointment(model));
    } on NetworkException catch (error) {
      return Error(NetworkFailure(error.message));
    } on ServerException catch (error) {
      return Error(ServerFailure(error.message, statusCode: error.statusCode));
    } on ParsingException catch (error) {
      return Error(ParsingFailure(error.message));
    } catch (_) {
      return const Error(UnknownFailure('Programarea nu a putut fi creată.'));
    }
  }
}
