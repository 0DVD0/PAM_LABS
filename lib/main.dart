import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:http/http.dart' as http;

import 'data/medical_http_repository.dart';
import 'domain/medical_repository.dart';
import 'presentation/constants/app_colors.dart';
import 'presentation/cubits/home/home_cubit.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  const baseUrl = String.fromEnvironment(
    'MEDICAL_API_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );
  final repository = MedicalHttpRepository(http.Client(), baseUrl);
  runApp(MedicalApp(repository: repository));
}

class MedicalApp extends StatelessWidget {
  final MedicalRepository repository;

  const MedicalApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Medical App',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: MultiRepositoryProvider(
        providers: [
          RepositoryProvider.value(value: BookMedicalAppointment(repository)),
          RepositoryProvider.value(value: LoadMedicalAppointments(repository)),
        ],
        child: BlocProvider(
          create: (_) => HomeCubit(LoadMedicalHome(repository))..loadData(),
          child: const HomeScreen(),
        ),
      ),
    );
  }
}
