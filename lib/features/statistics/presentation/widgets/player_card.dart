import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/constants/ui_constants.dart';

class PlayerCard extends StatelessWidget {
  final int rank;
  final String playerName;
  final String country;
  final int points;
  final String category;
  final String? imagePath;

  const PlayerCard({
    super.key,
    required this.rank,
    required this.playerName,
    required this.country,
    required this.points,
    required this.category,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: UIConstants.listItemPadding,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(UIConstants.borderRadiusLarge),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Rank
          SizedBox(
            width: UIConstants.iconSizeLarge,
            child: Text(
              rank.toString(),
              style: const TextStyle(
                fontSize: UIConstants.rankingNumberSize,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryBlue,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Player Avatar
          Container(
            width: UIConstants.playerImageMedium,
            height: UIConstants.playerImageMedium,
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              border: Border.all(color: AppColors.border, width: 1),
              borderRadius: BorderRadius.circular(
                UIConstants.borderRadiusLarge,
              ),
            ),
            child: imagePath != null
                ? ClipOval(
                    child: Image.asset(
                      imagePath!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.person,
                          color: Colors.grey.shade400,
                          size: 30,
                        );
                      },
                    ),
                  )
                : Icon(Icons.person, color: Colors.grey.shade400, size: 30),
          ),
          const SizedBox(width: 16),
          // Player Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  playerName,
                  style: const TextStyle(
                    fontSize: UIConstants.rankingPlayerNameSize,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  country,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          // Points
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(
                UIConstants.borderRadiusMedium,
              ),
            ),
            child: Column(
              children: [
                Text(
                  category,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  points.toString(),
                  style: const TextStyle(
                    fontSize: UIConstants.rankingScoreSize,
                    fontWeight: UIConstants.rankingScoreWeight,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
