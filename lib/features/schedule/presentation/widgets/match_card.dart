import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/constants/ui_constants.dart';
import '../../../teams/presentation/widgets/flag_container.dart';

class MatchCard extends StatelessWidget {
  final String tournament;
  final String matchType;
  final String team1;
  final String team1Flag;
  final String? team1Score;
  final String team2;
  final String team2Flag;
  final String? team2Score;
  final String? matchTime;
  final String? matchDate;
  final Map<String, String> odds;
  final bool isLive;
  final bool hasVideo;
  final bool hasNotification;
  final bool isFavorite;

  const MatchCard({
    super.key,
    required this.tournament,
    required this.matchType,
    required this.team1,
    required this.team1Flag,
    this.team1Score,
    required this.team2,
    required this.team2Flag,
    this.team2Score,
    this.matchTime,
    this.matchDate,
    required this.odds,
    this.isLive = false,
    this.hasVideo = false,
    this.hasNotification = false,
    this.isFavorite = false,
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
            padding: const EdgeInsets.all(12),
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
                      width: 32,
                      height: 32,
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
                const SizedBox(width: 10),
                Container(
                  width: UIConstants.iconSizeXLarge,
                  height: UIConstants.iconSizeXLarge,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.notifications_outlined,
                    size: UIConstants.iconSizeMedium,
                    color: AppColors.primaryBlue,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: UIConstants.iconSizeXLarge,
                  height: UIConstants.iconSizeXLarge,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.star_border,
                    size: UIConstants.iconSizeMedium,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
          // Match Info
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Team 1
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        team1,
                        style: const TextStyle(
                          fontSize: UIConstants.teamNameTextSize,
                          fontWeight: UIConstants.teamNameTextWeight,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 16),
                      GlassFlagContainer(flagPath: team1Flag, size: 36),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'VS',
                  style: TextStyle(
                    fontSize: UIConstants.vsTextSize,
                    fontWeight: UIConstants.vsTextWeight,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                // Team 2
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GlassFlagContainer(flagPath: team2Flag, size: 36),
                      const SizedBox(width: 16),
                      Text(
                        team2,
                        style: const TextStyle(
                          fontSize: UIConstants.teamNameTextSize,
                          fontWeight: UIConstants.teamNameTextWeight,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          if (matchTime != null) ...[
            const SizedBox(height: 12),
            // Countdown Timer
            Center(
              child: Column(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildTimeUnit(matchTime!.split(' : ')[0]),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          ':',
                          style: TextStyle(
                            fontSize: UIConstants.countdownTextSize,
                            fontWeight: UIConstants.countdownTextWeight,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      _buildTimeUnit(matchTime!.split(' : ')[1]),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          ':',
                          style: TextStyle(
                            fontSize: UIConstants.countdownTextSize,
                            fontWeight: UIConstants.countdownTextWeight,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      _buildTimeUnit(matchTime!.split(' : ')[2]),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    matchDate ?? '',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.dateText,
                    ),
                  ),
                ],
              ),
            ),
          ],

          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Text(
              '1X2',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          // Odds Section
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(child: _buildOddButton('W1', odds['W1'] ?? '')),
                const SizedBox(width: 8),
                Expanded(child: _buildOddButton('X', odds['X'] ?? '')),
                const SizedBox(width: 8),
                Expanded(child: _buildOddButton('W2', odds['W2'] ?? '')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeUnit(String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.lightBlue,
        borderRadius: BorderRadius.circular(UIConstants.borderRadiusSmall),
      ),
      child: Text(
        value,
        style: const TextStyle(
          fontSize: UIConstants.countdownTextSize,
          fontWeight: UIConstants.countdownTextWeight,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildOddButton(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.oddsBackground,
        borderRadius: BorderRadius.circular(UIConstants.borderRadiusSmall),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
          Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLockedOption() {
    return Expanded(
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.oddsBackground,
          borderRadius: BorderRadius.circular(UIConstants.borderRadiusSmall),
        ),
        child: Center(
          child: Icon(Icons.lock_outline, size: 18, color: AppColors.lockIcon),
        ),
      ),
    );
  }
}
