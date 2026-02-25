import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/constants/ui_constants.dart';
import 'flag_container.dart';

class TeamSelector extends StatelessWidget {
  final String flag;
  final String teamName;
  final VoidCallback onTap;
  final bool isChangeButton;

  const TeamSelector({
    super.key,
    required this.flag,
    required this.teamName,
    required this.onTap,
    this.isChangeButton = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isChangeButton) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: 70,
          margin: const EdgeInsets.only(right: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: UIConstants.teamCircleSize - 8,
                height: UIConstants.teamCircleSize - 8,
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primaryBlue.withValues(alpha: 0.3),
                    width: UIConstants.teamCircleBorderWidth,
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.settings,
                    size: 28,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                teamName,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GlassFlagContainer(flagPath: flag, size: 56),
            const SizedBox(height: 6),
            Text(
              teamName,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF666666),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
