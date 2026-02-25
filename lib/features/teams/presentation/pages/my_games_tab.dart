import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/constants/ui_constants.dart';
import '../../../../core/di/injection_container.dart';
import '../bloc/my_games/my_games_bloc.dart';
import '../bloc/my_games/my_games_event.dart';
import '../bloc/my_games/my_games_state.dart';
import '../widgets/team_selector.dart';
import '../../../schedule/presentation/widgets/match_card.dart';

class MyGamesTabNew extends StatelessWidget {
  const MyGamesTabNew({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MyGamesBloc>()..add(LoadFavoriteTeams()),
      child: Container(
        color: AppColors.background,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // My bets section
            Container(
              padding: UIConstants.cardPadding,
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
              child: Row(
                children: [
                  Container(
                    width: UIConstants.betIconSize,
                    height: UIConstants.betIconSize,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.access_time_filled,
                      color: AppColors.textWhite,
                      size: UIConstants.iconSizeLarge,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Text(
                    'My bets',
                    style: TextStyle(
                      fontSize: UIConstants.betTextSize,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // My teams section
            const Text(
              'My teams',
              style: TextStyle(
                fontSize: UIConstants.sectionHeaderFontSize,
                fontWeight: UIConstants.sectionHeaderFontWeight,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            // Team Selector Row with BLoC
            BlocBuilder<MyGamesBloc, MyGamesState>(
              builder: (context, state) {
                if (state is MyGamesLoaded) {
                  return SizedBox(
                    height: 90,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        TeamSelector(
                          flag: '⚙️',
                          teamName: 'Change',
                          onTap: () {},
                          isChangeButton: true,
                        ),
                        ...state.favoriteTeams.map(
                          (team) => TeamSelector(
                            flag: team.flagPath,
                            teamName: team.name,
                            onTap: () {},
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return const SizedBox(
                  height: 90,
                  child: Center(child: CircularProgressIndicator()),
                );
              },
            ),
            const SizedBox(height: 20),
            // Teams' matches section
            const Text(
              'Teams\' matches',
              style: TextStyle(
                fontSize: UIConstants.sectionHeaderFontSize,
                fontWeight: UIConstants.sectionHeaderFontWeight,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            BlocBuilder<MyGamesBloc, MyGamesState>(
              builder: (context, state) {
                if (state is MyGamesLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is MyGamesError) {
                  return Center(child: Text(state.message));
                } else if (state is MyGamesLoaded) {
                  if (state.teamMatches.isEmpty) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.0),
                        child: Text('No matches found for your teams'),
                      ),
                    );
                  }
                  return Column(
                    children: state.teamMatches
                        .map(
                          (match) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: MatchCard(
                              tournament: match.tournament,
                              matchType: '1X2',
                              team1: match.team1Name,
                              team1Flag: match.team1Flag,
                              team2: match.team2Name,
                              team2Flag: match.team2Flag,
                              matchTime: '03 : 45 : 42',
                              matchDate:
                                  '${match.matchDate.day.toString().padLeft(2, '0')}.${match.matchDate.month.toString().padLeft(2, '0')}.${match.matchDate.year.toString().substring(2)} ${match.matchTime}',
                              odds: const {
                                'W1': '1.079',
                                'X': '25',
                                'W2': '8.8',
                              },
                              isLive: match.status == 'live',
                              hasVideo: false,
                              hasNotification: match.hasNotification,
                              isFavorite: match.isFavorite,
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
