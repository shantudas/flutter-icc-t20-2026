import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/constants/ui_constants.dart';
import '../../../teams/presentation/widgets/flag_container.dart';

class ResultMatchCard extends StatelessWidget {
  final String tournament;
  final String team1;
  final String team1Flag;
  final String team1Score;
  final String team2;
  final String team2Flag;
  final String team2Score;
  final String matchDate;
  final bool hasNotification;
  final bool isFavorite;
  final String? additionalInfo;

  const ResultMatchCard({
    super.key,
    required this.tournament,
    required this.team1,
    required this.team1Flag,
    required this.team1Score,
    required this.team2,
    required this.team2Flag,
    required this.team2Score,
    required this.matchDate,
    this.hasNotification = false,
    this.isFavorite = false,
    this.additionalInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(UIConstants.matchCardBorderRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: UIConstants.iconSizeXLarge,
                  height: UIConstants.iconSizeXLarge,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.cardBackground,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/icc_logo.png',
                      width: UIConstants.flagSizeLarge,
                      height: UIConstants.flagSizeLarge,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.blue.shade700,
                                Colors.blue.shade400,
                              ],
                            ),
                          ),
                          child: const Icon(
                            Icons.sports_cricket,
                            size: 18,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    tournament,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          // Match Result Info
          Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 0,
              bottom: 16,
            ),
            child: Column(
              children: [
                // Team 1
                Row(
                  children: [
                    GlassFlagContainer(
                      flagPath: team1Flag,
                      size: UIConstants.flagSizeLarge,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        team1,
                        style: const TextStyle(
                          fontSize: UIConstants.teamNameTextSize,
                          fontWeight: UIConstants.teamNameTextWeight,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      team1Score,
                      style: const TextStyle(
                        fontSize: UIConstants.scoreTextSize,
                        fontWeight: UIConstants.scoreTextWeight,
                        color: AppColors.scoreText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Team 2
                Row(
                  children: [
                    GlassFlagContainer(
                      flagPath: team2Flag,
                      size: UIConstants.flagSizeLarge,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        team2,
                        style: const TextStyle(
                          fontSize: UIConstants.teamNameTextSize,
                          fontWeight: UIConstants.teamNameTextWeight,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      team2Score,
                      style: const TextStyle(
                        fontSize: UIConstants.scoreTextSize,
                        fontWeight: UIConstants.scoreTextWeight,
                        color: AppColors.scoreText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Match Date/Time
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
            child: Center(
              child: Text(
                matchDate,
                style: const TextStyle(fontSize: 12, color: AppColors.dateText),
              ),
            ),
          ),

          // Additional Information (expandable)
          if (additionalInfo != null)
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
              child: Row(
                children: [
                  Text(
                    'Additional information',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: UIConstants.iconSizeMedium,
                    color: AppColors.primaryBlue,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
