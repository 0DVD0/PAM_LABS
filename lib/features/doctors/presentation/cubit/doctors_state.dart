import 'package:equatable/equatable.dart';

import '../../domain/entities/doctor.dart';

enum DoctorSort { defaultOrder, name, price }

sealed class DoctorsState extends Equatable {
  const DoctorsState();
  @override
  List<Object?> get props => [];
}

final class DoctorsInitial extends DoctorsState {
  const DoctorsInitial();
}

final class DoctorsLoading extends DoctorsState {
  const DoctorsLoading();
}

final class DoctorsSuccess extends DoctorsState {
  const DoctorsSuccess({
    required this.allDoctors,
    required this.visibleDoctors,
    this.query = '',
    this.onlyFavorites = false,
    this.sort = DoctorSort.defaultOrder,
    this.favoriteIds = const {},
  });

  final List<Doctor> allDoctors;
  final List<Doctor> visibleDoctors;
  final String query;
  final bool onlyFavorites;
  final DoctorSort sort;
  final Set<int> favoriteIds;

  @override
  List<Object?> get props => [
    allDoctors,
    visibleDoctors,
    query,
    onlyFavorites,
    sort,
    favoriteIds,
  ];
}

final class DoctorsEmpty extends DoctorsState {
  const DoctorsEmpty({this.filtered = false});
  final bool filtered;
  @override
  List<Object?> get props => [filtered];
}

final class DoctorsError extends DoctorsState {
  const DoctorsError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
