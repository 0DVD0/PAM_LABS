import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/medical_repository.dart';

import '../../../domain/models/appointment_details.dart';
import 'appointment_state.dart';

class AppointmentCubit extends Cubit<AppointmentState> {
  final AppointmentDetails details;
  final String doctorId;
  final BookMedicalAppointment book;

  AppointmentCubit(this.details, this.doctorId, this.book)
    : super(
        AppointmentState(
          selectedHourId: _initialHourId(details),
          selectedDateId: _initialDateId(details),
        ),
      );

  static String _initialHourId(AppointmentDetails details) {
    return details.workingHours
        .firstWhere(
          (slot) => slot.selected,
          orElse: () => details.workingHours.first,
        )
        .id;
  }

  static String _initialDateId(AppointmentDetails details) {
    return details.dates
        .firstWhere((slot) => slot.selected, orElse: () => details.dates.first)
        .id;
  }

  void selectHour(String id) {
    emit(state.copyWith(selectedHourId: id, clearMessage: true));
  }

  void selectDate(String id) {
    emit(state.copyWith(selectedDateId: id, clearMessage: true));
  }

  Future<void> bookAppointment() async {
    if (state.isBooking) return;
    final selection = state;
    emit(state.copyWith(isBooking: true, clearMessage: true));
    try {
      await book(doctorId, selection.selectedDateId, selection.selectedHourId);
    } catch (_) {
      if (!isClosed) {
        emit(
          state.copyWith(
            isBooking: false,
            confirmationMessage:
                'Booking failed. Check that the API is running and try again.',
          ),
        );
      }
      return;
    }
    if (isClosed) return;

    final hour = details.workingHours
        .firstWhere((slot) => slot.id == selection.selectedHourId)
        .label;
    final date = details.dates
        .firstWhere((slot) => slot.id == selection.selectedDateId)
        .label;

    emit(
      state.copyWith(
        isBooking: false,
        confirmationMessage: 'Appointment booked for $date at $hour.',
      ),
    );
  }
}
