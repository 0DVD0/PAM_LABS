import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/result/result.dart';
import '../../domain/entities/doctor.dart';
import '../../domain/usecases/get_doctors.dart';
import 'doctors_state.dart';

class DoctorsCubit extends Cubit<DoctorsState> {
  DoctorsCubit(this._getDoctors) : super(const DoctorsInitial());
  final GetDoctors _getDoctors;

  Future<void> loadDoctors() async {
    emit(const DoctorsLoading());
    final result = await _getDoctors();
    switch (result) {
      case Success(data: final doctors):
        if (doctors.isEmpty) {
          emit(const DoctorsEmpty());
        } else {
          emit(DoctorsSuccess(allDoctors: doctors, visibleDoctors: doctors));
        }
      case Error(failure: final failure):
        emit(DoctorsError(failure.message));
    }
  }

  void search(String value) => _update(query: value);

  void toggleFavoritesFilter() {
    final current = state;
    if (current is DoctorsSuccess) {
      _update(onlyFavorites: !current.onlyFavorites);
    }
  }

  void changeSort(DoctorSort sort) => _update(sort: sort);

  void toggleFavorite(int doctorId) {
    final current = state;
    if (current is! DoctorsSuccess) return;
    final ids = {...current.favoriteIds};
    ids.contains(doctorId) ? ids.remove(doctorId) : ids.add(doctorId);
    _update(favoriteIds: ids);
  }

  void _update({
    String? query,
    bool? onlyFavorites,
    DoctorSort? sort,
    Set<int>? favoriteIds,
  }) {
    final current = state;
    if (current is! DoctorsSuccess) return;
    final nextQuery = query ?? current.query;
    final nextFavoritesOnly = onlyFavorites ?? current.onlyFavorites;
    final nextSort = sort ?? current.sort;
    final nextFavoriteIds = favoriteIds ?? current.favoriteIds;

    List<Doctor> visible = current.allDoctors.where((doctor) {
      final text = nextQuery.trim().toLowerCase();
      final matchesText =
          text.isEmpty ||
          doctor.name.toLowerCase().contains(text) ||
          doctor.specialty.toLowerCase().contains(text);
      final matchesFavorite =
          !nextFavoritesOnly || nextFavoriteIds.contains(doctor.id);
      return matchesText && matchesFavorite;
    }).toList();

    if (nextSort == DoctorSort.name) {
      visible.sort((a, b) => a.name.compareTo(b.name));
    } else if (nextSort == DoctorSort.price) {
      visible.sort((a, b) => a.price.compareTo(b.price));
    }

    emit(
      DoctorsSuccess(
        allDoctors: current.allDoctors,
        visibleDoctors: visible,
        query: nextQuery,
        onlyFavorites: nextFavoritesOnly,
        sort: nextSort,
        favoriteIds: nextFavoriteIds,
      ),
    );
  }
}
