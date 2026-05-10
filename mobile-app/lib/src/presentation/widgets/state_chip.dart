import 'package:flutter/material.dart';
import 'package:medidor_agua/core/theme/app_colors.dart';

enum StateChip { active, pending }

class StateChipWidget extends StatelessWidget {
  const StateChipWidget({super.key, required this.state});

  final StateChip state;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: state == StateChip.active ? AppColors.active : AppColors.warning,
      ),
      child: Text(
        state == StateChip.active ? 'Activo' : 'Pendiente',
        style: TextStyle(
          color: state == StateChip.active
              ? AppColors.activeDark
              : AppColors.warningDark,
        ),
      ),
    );
  }
}
