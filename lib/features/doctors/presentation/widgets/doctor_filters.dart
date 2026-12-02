import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../cubit/doctors_state.dart';

class DoctorFilters extends StatelessWidget {
  const DoctorFilters({
    super.key,
    required this.onlyFavorites,
    required this.sort,
    required this.onFavorites,
    required this.onSort,
  });

  final bool onlyFavorites;
  final DoctorSort sort;
  final VoidCallback onFavorites;
  final ValueChanged<DoctorSort> onSort;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      FilterChip(
        selected: onlyFavorites,
        label: const Text('Favorite'),
        avatar: const Icon(Icons.favorite, size: 18),
        selectedColor: AppColors.primaryLight,
        onSelected: (_) => onFavorites(),
      ),
      const Spacer(),
      DropdownButton<DoctorSort>(
        value: sort,
        underline: const SizedBox.shrink(),
        items: const [
          DropdownMenuItem(
            value: DoctorSort.defaultOrder,
            child: Text('Implicit'),
          ),
          DropdownMenuItem(value: DoctorSort.name, child: Text('După nume')),
          DropdownMenuItem(value: DoctorSort.price, child: Text('După preț')),
        ],
        onChanged: (value) {
          if (value != null) onSort(value);
        },
      ),
    ],
  );
}
