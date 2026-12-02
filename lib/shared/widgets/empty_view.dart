import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({super.key, this.message = 'Nu au fost găsite rezultate.'});
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.search_off, size: 58, color: AppColors.muted),
        const SizedBox(height: 12),
        Text(message),
      ],
    ),
  );
}
