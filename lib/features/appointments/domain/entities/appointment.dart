import 'package:equatable/equatable.dart';

class Appointment extends Equatable {
  const Appointment({
    this.id,
    required this.doctorId,
    required this.patientName,
    required this.date,
    required this.time,
    required this.notes,
  });

  final int? id;
  final int doctorId;
  final String patientName;
  final String date;
  final String time;
  final String notes;

  @override
  List<Object?> get props => [id, doctorId, patientName, date, time, notes];
}
