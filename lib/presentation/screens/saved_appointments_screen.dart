import 'package:flutter/material.dart';

import '../../domain/medical_repository.dart';
import '../../domain/models/appointment_details.dart';
import '../../domain/models/appointment_slot.dart';
import '../../domain/models/doctor.dart';
import '../../domain/models/saved_appointment.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';

class SavedAppointmentsScreen extends StatefulWidget {
  const SavedAppointmentsScreen({
    super.key,
    required this.load,
    required this.doctors,
    required this.details,
    required this.onDoctorTap,
  });

  final LoadMedicalAppointments load;
  final List<Doctor> doctors;
  final AppointmentDetails details;
  final Future<void> Function(Doctor) onDoctorTap;

  @override
  State<SavedAppointmentsScreen> createState() =>
      _SavedAppointmentsScreenState();
}

class _SavedAppointmentsScreenState extends State<SavedAppointmentsScreen> {
  late Future<List<SavedAppointment>> _appointments;

  @override
  void initState() {
    super.initState();
    _appointments = widget.load();
  }

  Future<void> _refresh() async {
    final request = widget.load();
    setState(() => _appointments = request);
    try {
      await request;
    } catch (_) {
      // FutureBuilder renders the error and retry action.
    }
  }

  String _label(List<AppointmentSlot> slots, String id) {
    for (final slot in slots) {
      if (slot.id == id) return slot.label;
    }
    return id;
  }

  @override
  Widget build(BuildContext context) {
    final doctorsById = {
      for (final doctor in widget.doctors) doctor.id: doctor,
    };
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Appointments'),
        actions: [
          IconButton(
            onPressed: _refresh,
            tooltip: 'Refresh appointments',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<SavedAppointment>>(
        future: _appointments,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const LoadingView();
          }
          if (snapshot.hasError) {
            return ErrorView(
              message:
                  'Could not load appointments. Check that the API is running.',
              onRetry: _refresh,
            );
          }
          final appointments = snapshot.data!.reversed.toList(growable: false);
          if (appointments.isEmpty) {
            return const Center(child: Text('No appointments yet.'));
          }
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: appointments.length,
              itemBuilder: (context, index) {
                final appointment = appointments[index];
                final doctor = doctorsById[appointment.doctorId];
                final date = _label(widget.details.dates, appointment.dateId);
                final hour = _label(
                  widget.details.workingHours,
                  appointment.hourId,
                );
                return ListTile(
                  leading: doctor == null
                      ? const CircleAvatar(child: Icon(Icons.person_outline))
                      : CircleAvatar(
                          backgroundImage: AssetImage(doctor.listImageAsset),
                        ),
                  title: Text(doctor?.name ?? 'Doctor ${appointment.doctorId}'),
                  subtitle: Text(
                    [
                      if (doctor != null) doctor.specialty,
                      '$date · $hour',
                    ].join('\n'),
                  ),
                  trailing: doctor == null
                      ? null
                      : const Icon(Icons.chevron_right),
                  onTap: doctor == null
                      ? null
                      : () async {
                          await widget.onDoctorTap(doctor);
                          if (mounted) await _refresh();
                        },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
