class SavedAppointment {
  const SavedAppointment({
    required this.id,
    required this.doctorId,
    required this.dateId,
    required this.hourId,
  });

  final int id;
  final String doctorId;
  final String dateId;
  final String hourId;
}
