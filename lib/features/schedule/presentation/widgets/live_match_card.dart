import 'package:flutter/material.dart';
import 'dart:ui';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/constants/ui_constants.dart';
import '../../../teams/presentation/widgets/flag_container.dart';

class LiveMatchCard extends StatefulWidget {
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

  const LiveMatchCard({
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
  State<LiveMatchCard> createState() => _LiveMatchCardState();
}

class _LiveMatchCardState extends State<LiveMatchCard> {
  bool _showOdds = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _showOdds = !_showOdds;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(
            UIConstants.matchCardBorderRadius,
          ),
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
                      widget.tournament,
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
                  Container(
                    width: UIConstants.iconSizeXLarge,
                    height: UIConstants.iconSizeXLarge,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLight,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.play_circle_outline,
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

            Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 0,
                top: 0,
                bottom: 16,
              ),
              child: Text(
                widget.matchType,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
            ),

            // Match Info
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
                      GlassFlagContainer(flagPath: widget.team1Flag, size: 36),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          widget.team1,
                          style: const TextStyle(
                            fontSize: UIConstants.teamNameTextSize,
                            fontWeight: UIConstants.teamNameTextWeight,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      if (widget.team1Score != null)
                        Text(
                          widget.team1Score!,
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
                      GlassFlagContainer(flagPath: widget.team2Flag, size: 36),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          widget.team2,
                          style: const TextStyle(
                            fontSize: UIConstants.teamNameTextSize,
                            fontWeight: UIConstants.teamNameTextWeight,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      if (widget.team2Score != null)
                        Text(
                          widget.team2Score!,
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

            // Conditional Odds or Betting Section
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: AnimatedCrossFade(
                duration: const Duration(milliseconds: 300),
                crossFadeState: _showOdds
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
                firstChild: _buildOddsSection(),
                secondChild: _buildLockedBettingOptions(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOddsSection() {
    return Row(
      children: [
        Expanded(child: _buildOddButton('W1', widget.odds['W1'] ?? '')),
        const SizedBox(width: 8),
        Expanded(child: _buildOddButton('X', widget.odds['X'] ?? '')),
        const SizedBox(width: 8),
        Expanded(child: _buildOddButton('W2', widget.odds['W2'] ?? '')),
      ],
    );
  }

  Widget _buildLockedBettingOptions() {
    return Row(
      children: [
        _buildLockedOption(),
        const SizedBox(width: 8),
        _buildLockedOption(),
        const SizedBox(width: 8),
        _buildLockedOption(),
      ],
    );
  }

  Widget _buildOddButton(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.oddsBackground,
        borderRadius: BorderRadius.circular(
          UIConstants.oddsContainerBorderRadius,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
          Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: UIConstants.oddsTextSize,
              fontWeight: UIConstants.oddsTextWeight,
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.oddsBackground,
          borderRadius: BorderRadius.circular(
            UIConstants.oddsContainerBorderRadius,
          ),
        ),
        child: Center(
          child: Icon(
            Icons.lock,
            size: UIConstants.lockIconSize,
            color: AppColors.lockIcon,
          ),
        ),
      ),
    );
  }
}
