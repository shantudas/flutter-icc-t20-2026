import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/constants/ui_constants.dart';
import '../../../../core/di/injection_container.dart';
import '../bloc/statistics/statistics_bloc.dart';
import '../bloc/statistics/statistics_event.dart';
import '../bloc/statistics/statistics_state.dart';
import '../widgets/player_card.dart';

class StatisticsTabNew extends StatelessWidget {
  const StatisticsTabNew({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<StatisticsBloc>()..add(LoadTopPlayers()),
      child: Container(
        color: AppColors.background,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Standings Section
            Container(
              padding: UIConstants.cardPadding,
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(
                  UIConstants.matchCardBorderRadius,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: UIConstants.betIconSize,
                    height: UIConstants.betIconSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryBlue.withAlpha(25),
                    ),
                    child: const Icon(
                      Icons.calendar_view_month_outlined,
                      color: AppColors.primaryBlue,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Standings',
                        style: TextStyle(
                          fontSize: UIConstants.teamNameTextSize,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Find out the teams\' rankings',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Top Players Section
            const Text(
              'Top players',
              style: TextStyle(
                fontSize: UIConstants.sectionHeaderFontSize,
                fontWeight: UIConstants.sectionHeaderFontWeight,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            BlocBuilder<StatisticsBloc, StatisticsState>(
              builder: (context, state) {
                if (state is StatisticsLoading) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: CircularProgressIndicator(),
                    ),
                  );
                } else if (state is StatisticsError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Text(state.message),
                    ),
                  );
                } else if (state is StatisticsLoaded) {
                  return Column(
                    children: state.topPlayers
                        .map(
                          (player) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: PlayerCard(
                              rank: player.rank,
                              playerName: player.name,
                              country: player.country,
                              points: player.points,
                              category: player.category,
                              imagePath: player.imagePath,
                            ),
                          ),
                        )
                        .toList(),
                  );
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
