import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../cubit/doctors_cubit.dart';
import '../cubit/doctors_state.dart';
import '../widgets/doctor_card.dart';
import '../widgets/doctor_filters.dart';
import 'doctor_details_page.dart';

class DoctorsPage extends StatefulWidget {
  const DoctorsPage({super.key});

  @override
  State<DoctorsPage> createState() => _DoctorsPageState();
}

class _DoctorsPageState extends State<DoctorsPage> {
  @override
  void initState() {
    super.initState();
    context.read<DoctorsCubit>().loadDoctors();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(
      backgroundColor: AppColors.background,
      title: const Text('Medical REST API'),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 16),
          child: Icon(Icons.cloud_done, color: AppColors.primary),
        ),
      ],
    ),
    body: BlocBuilder<DoctorsCubit, DoctorsState>(
      builder: (context, state) {
        if (state is DoctorsInitial || state is DoctorsLoading) {
          return const LoadingView();
        }
        if (state is DoctorsError) {
          return ErrorView(
            message: state.message,
            onRetry: context.read<DoctorsCubit>().loadDoctors,
          );
        }
        if (state is DoctorsEmpty) return const EmptyView();

        final success = state as DoctorsSuccess;
        return RefreshIndicator(
          onRefresh: context.read<DoctorsCubit>().loadDoctors,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
            children: [
              TextField(
                onChanged: context.read<DoctorsCubit>().search,
                decoration: InputDecoration(
                  hintText: 'Caută doctor sau specialitate',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              DoctorFilters(
                onlyFavorites: success.onlyFavorites,
                sort: success.sort,
                onFavorites: context.read<DoctorsCubit>().toggleFavoritesFilter,
                onSort: context.read<DoctorsCubit>().changeSort,
              ),
              const SizedBox(height: 8),
              Text(
                '${success.visibleDoctors.length} doctori primiți prin HTTP',
                style: const TextStyle(color: AppColors.muted),
              ),
              const SizedBox(height: 12),
              if (success.visibleDoctors.isEmpty)
                const SizedBox(height: 300, child: EmptyView())
              else
                ...success.visibleDoctors.map(
                  (doctor) => DoctorCard(
                    doctor: doctor,
                    isFavorite: success.favoriteIds.contains(doctor.id),
                    onFavorite: () =>
                        context.read<DoctorsCubit>().toggleFavorite(doctor.id),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => DoctorDetailsPage(doctor: doctor),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    ),
  );
}
