import '../../../../core/result/result.dart';
import '../entities/appointment.dart';

abstract interface class AppointmentRepository {
  Future<Result<Appointment>> createAppointment(Appointment appointment);
}
