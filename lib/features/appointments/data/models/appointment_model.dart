import '../../domain/entities/appointment.dart';

class AppointmentModel extends Appointment {
  const AppointmentModel({
    super.id,
    required super.doctorId,
    required super.patientName,
    required super.date,
    required super.time,
    required super.notes,
  });

  factory AppointmentModel.fromEntity(Appointment entity) => AppointmentModel(
    id: entity.id,
    doctorId: entity.doctorId,
    patientName: entity.patientName,
    date: entity.date,
    time: entity.time,
    notes: entity.notes,
  );

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'] as int?,
      doctorId: json['userId'] as int,
      patientName: json['title'] as String,
      date: json['date'] as String? ?? '',
      time: json['time'] as String? ?? '',
      notes: json['body'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'userId': doctorId,
    'title': patientName,
    'body': notes,
    'date': date,
    'time': time,
  };
}
