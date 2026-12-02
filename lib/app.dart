import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/constants/app_colors.dart';
import 'features/appointments/domain/usecases/create_appointment.dart';
import 'features/appointments/presentation/cubit/appointment_cubit.dart';
import 'features/doctors/domain/usecases/get_doctors.dart';
import 'features/doctors/presentation/cubit/doctors_cubit.dart';
import 'features/doctors/presentation/pages/doctors_page.dart';

class MedicalApiApp extends StatelessWidget {
  const MedicalApiApp({
    super.key,
    required this.getDoctors,
    required this.createAppointment,
  });

  final GetDoctors getDoctors;
  final CreateAppointment createAppointment;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => DoctorsCubit(getDoctors)),
      BlocProvider(create: (_) => AppointmentCubit(createAppointment)),
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Medical REST API',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const DoctorsPage(),
    ),
  );
}
