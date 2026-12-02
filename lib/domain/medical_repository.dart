import 'models/app_data.dart';
import 'models/saved_appointment.dart';

abstract interface class MedicalRepository {
  Future<AppData> getMedicalData();
  Future<List<SavedAppointment>> getAppointments();
  Future<void> bookAppointment(String doctorId, String dateId, String hourId);
}

class LoadMedicalAppointments {
  const LoadMedicalAppointments(this.repository);
  final MedicalRepository repository;
  Future<List<SavedAppointment>> call() => repository.getAppointments();
}

class LoadMedicalHome {
  const LoadMedicalHome(this.repository);
  final MedicalRepository repository;
  Future<AppData> call() => repository.getMedicalData();
}

class BookMedicalAppointment {
  const BookMedicalAppointment(this.repository);
  final MedicalRepository repository;
  Future<void> call(String doctorId, String dateId, String hourId) =>
      repository.bookAppointment(doctorId, dateId, hourId);
}
