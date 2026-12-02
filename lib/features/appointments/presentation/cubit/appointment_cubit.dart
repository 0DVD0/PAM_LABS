import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/result/result.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/usecases/create_appointment.dart';
import 'appointment_state.dart';

class AppointmentCubit extends Cubit<AppointmentState> {
  AppointmentCubit(this._createAppointment) : super(const AppointmentInitial());
  final CreateAppointment _createAppointment;

  Future<void> submit(Appointment appointment) async {
    emit(const AppointmentSubmitting());
    final result = await _createAppointment(appointment);
    switch (result) {
      case Success(data: final created):
        emit(AppointmentCreated(created));
      case Error(failure: final failure):
        emit(AppointmentError(failure.message));
    }
  }
}
