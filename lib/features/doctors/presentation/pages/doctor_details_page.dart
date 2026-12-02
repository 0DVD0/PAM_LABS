import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../appointments/domain/entities/appointment.dart';
import '../../../appointments/presentation/cubit/appointment_cubit.dart';
import '../../../appointments/presentation/cubit/appointment_state.dart';
import '../../domain/entities/doctor.dart';

class DoctorDetailsPage extends StatefulWidget {
  const DoctorDetailsPage({super.key, required this.doctor});
  final Doctor doctor;

  @override
  State<DoctorDetailsPage> createState() => _DoctorDetailsPageState();
}

class _DoctorDetailsPageState extends State<DoctorDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
  String _date = '2026-12-04';
  String _time = '11:00';

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) => BlocConsumer<AppointmentCubit, AppointmentState>(
    listener: (context, state) {
      if (state is AppointmentCreated) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Programarea #${state.appointment.id} a fost transmisă.',
            ),
            backgroundColor: Colors.green,
          ),
        );
      } else if (state is AppointmentError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.message), backgroundColor: Colors.red),
        );
      }
    },
    builder: (context, state) {
      final submitting = state is AppointmentSubmitting;
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text('Detalii și programare')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(
                      widget.doctor.imageAsset,
                      width: 160,
                      height: 160,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  widget.doctor.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                  ),
                ),
                Text(
                  widget.doctor.specialty,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 18),
                _Info(icon: Icons.business, text: widget.doctor.clinic),
                _Info(icon: Icons.location_city, text: widget.doctor.city),
                _Info(icon: Icons.email_outlined, text: widget.doctor.email),
                _Info(icon: Icons.phone_outlined, text: widget.doctor.phone),
                _Info(
                  icon: Icons.payments_outlined,
                  text:
                      '\$${widget.doctor.price.toStringAsFixed(0)} consultația',
                ),
                const Divider(height: 36),
                const Text(
                  'Creează programare (HTTP POST)',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Numele pacientului',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Introdu numele pacientului'
                      : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _date,
                  decoration: const InputDecoration(
                    labelText: 'Data',
                    border: OutlineInputBorder(),
                  ),
                  items: const ['2026-12-04', '2026-12-05', '2026-12-06']
                      .map(
                        (value) =>
                            DropdownMenuItem(value: value, child: Text(value)),
                      )
                      .toList(),
                  onChanged: (value) => _date = value ?? _date,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _time,
                  decoration: const InputDecoration(
                    labelText: 'Ora',
                    border: OutlineInputBorder(),
                  ),
                  items: const ['10:00', '11:00', '12:00']
                      .map(
                        (value) =>
                            DropdownMenuItem(value: value, child: Text(value)),
                      )
                      .toList(),
                  onChanged: (value) => _time = value ?? _time,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Observații',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: submitting ? null : _submit,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: submitting
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Trimite programarea'),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AppointmentCubit>().submit(
      Appointment(
        doctorId: widget.doctor.id,
        patientName: _nameController.text.trim(),
        date: _date,
        time: _time,
        notes: _notesController.text.trim(),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 21),
        const SizedBox(width: 10),
        Expanded(child: Text(text)),
      ],
    ),
  );
}
