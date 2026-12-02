import '../../../../core/result/result.dart';
import '../entities/appointment.dart';
import '../repositories/appointment_repository.dart';

class CreateAppointment {
  const CreateAppointment(this._repository);
  final AppointmentRepository _repository;

  Future<Result<Appointment>> call(Appointment appointment) =>
      _repository.createAppointment(appointment);
}
