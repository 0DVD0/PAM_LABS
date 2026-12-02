import 'package:equatable/equatable.dart';

import '../../domain/entities/appointment.dart';

sealed class AppointmentState extends Equatable {
  const AppointmentState();
  @override
  List<Object?> get props => [];
}

final class AppointmentInitial extends AppointmentState {
  const AppointmentInitial();
}

final class AppointmentSubmitting extends AppointmentState {
  const AppointmentSubmitting();
}

final class AppointmentCreated extends AppointmentState {
  const AppointmentCreated(this.appointment);
  final Appointment appointment;
  @override
  List<Object?> get props => [appointment];
}

final class AppointmentError extends AppointmentState {
  const AppointmentError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
