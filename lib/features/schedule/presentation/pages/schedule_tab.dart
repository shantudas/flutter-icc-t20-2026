import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/constants/ui_constants.dart';
import '../../../../core/di/injection_container.dart';
import '../bloc/schedule/schedule_bloc.dart';
import '../bloc/schedule/schedule_event.dart';
import '../bloc/schedule/schedule_state.dart';
import '../widgets/date_selector.dart';
import '../widgets/live_match_card.dart';
import '../widgets/match_card.dart';
import '../widgets/result_match_card.dart';

class ScheduleTabNew extends StatefulWidget {
  const ScheduleTabNew({super.key});

  @override
  State<ScheduleTabNew> createState() => _ScheduleTabNewState();
}

class _ScheduleTabNewState extends State<ScheduleTabNew> {
  DateTime selectedDate = DateTime(2026, 2, 18);

  final List<DateTime> eventDates = [DateTime(2026, 2, 18)];

  void _onDateSelected(DateTime date) {
    setState(() {
      selectedDate = date;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<ScheduleBloc>()..add(LoadMatchesByDate(selectedDate)),
      child: Container(
        color: AppColors.background,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Builder(
              builder: (context) => DateSelector(
                selectedDate: selectedDate,
                eventDates: eventDates,
                onDateSelected: (date) {
                  _onDateSelected(date);
                  context.read<ScheduleBloc>().add(LoadMatchesByDate(date));
                },
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<ScheduleBloc, ScheduleState>(
                builder: (context, state) {
                  if (state is ScheduleLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ScheduleError) {
                    return Center(child: Text(state.message));
                  } else if (state is ScheduleLoaded) {
                    return _buildContent(
                      state.liveMatches,
                      state.upcomingMatches,
                      state.completedMatches,
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(liveMatches, upcomingMatches, completedMatches) {
    // Determine view based on date and available matches
    if (completedMatches.isNotEmpty &&
        liveMatches.isEmpty &&
        upcomingMatches.isEmpty) {
      return _buildResultsView(completedMatches);
    } else if (upcomingMatches.isNotEmpty &&
        liveMatches.isEmpty &&
        completedMatches.isEmpty) {
      return _buildPreMatchView(upcomingMatches);
    } else {
      return _buildDefaultView(liveMatches, upcomingMatches);
    }
  }

  Widget _buildResultsView(completedMatches) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        const Text(
          'Results',
          style: TextStyle(
            fontSize: UIConstants.sectionHeaderFontSize,
            fontWeight: UIConstants.sectionHeaderFontWeight,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        ...completedMatches.map(
          (match) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ResultMatchCard(
              tournament: match.tournament,
              team1: match.team1Name,
              team1Flag: match.team1Flag,
              team1Score: match.team1Score ?? '',
              team2: match.team2Name,
              team2Flag: match.team2Flag,
              team2Score: match.team2Score ?? '',
              matchDate:
                  '${match.matchDate.day.toString().padLeft(2, '0')}.${match.matchDate.month.toString().padLeft(2, '0')}.${match.matchDate.year} (${match.matchTime})',
              hasNotification: match.hasNotification,
              isFavorite: match.isFavorite,
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildPreMatchView(upcomingMatches) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        const Text(
          'Pre-match events',
          style: TextStyle(
            fontSize: UIConstants.sectionHeaderFontSize,
            fontWeight: UIConstants.sectionHeaderFontWeight,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        ...upcomingMatches.map(
          (match) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: MatchCard(
              tournament: match.tournament,
              matchType: '1X2',
              team1: match.team1Name,
              team1Flag: match.team1Flag,
              team2: match.team2Name,
              team2Flag: match.team2Flag,
              matchTime: '03 : 44 : 43',
              matchDate:
                  '${match.matchDate.day.toString().padLeft(2, '0')}.${match.matchDate.month.toString().padLeft(2, '0')}.${match.matchDate.year.toString().substring(2)} ${match.matchTime}',
              odds: const {'W1': '1.079', 'X': '25', 'W2': '8.8'},
              isLive: false,
              hasVideo: false,
              hasNotification: match.hasNotification,
              isFavorite: match.isFavorite,
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildDefaultView(liveMatches, upcomingMatches) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        if (liveMatches.isNotEmpty) ...[
          Row(
            children: [
              const Text(
                'Live events',
                style: TextStyle(
                  fontSize: UIConstants.sectionHeaderFontSize,
                  fontWeight: UIConstants.sectionHeaderFontWeight,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: UIConstants.liveIndicatorSize,
                height: UIConstants.liveIndicatorSize,
                decoration: const BoxDecoration(
                  color: AppColors.liveIndicator,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...liveMatches.map(
            (match) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: LiveMatchCard(
                tournament: match.tournament,
                matchType: 'T20',
                team1: match.team1Name,
                team1Flag: match.team1Flag,
                team1Score: match.team1Score ?? '0/0',
                team2: match.team2Name,
                team2Flag: match.team2Flag,
                team2Score: match.team2Score ?? '0/0',
                odds: const {'W1': '1.075', 'X': '25', 'W2': '8.48'},
                isLive: true,
                hasVideo: true,
                hasNotification: match.hasNotification,
                isFavorite: match.isFavorite,
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
        if (upcomingMatches.isNotEmpty) ...[
          const Text(
            'Pre-match events',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 12),
          ...upcomingMatches.map(
            (match) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: MatchCard(
                tournament: match.tournament,
                matchType: '1X2',
                team1: match.team1Name,
                team1Flag: match.team1Flag,
                team2: match.team2Name,
                team2Flag: match.team2Flag,
                matchTime: '03 : 44 : 43',
                matchDate:
                    '${match.matchDate.day.toString().padLeft(2, '0')}.${match.matchDate.month.toString().padLeft(2, '0')}.${match.matchDate.year.toString().substring(2)} ${match.matchTime}',
                odds: const {'W1': '1.079', 'X': '25', 'W2': '8.8'},
                isLive: false,
                hasVideo: false,
                hasNotification: match.hasNotification,
                isFavorite: match.isFavorite,
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
      ],
    );
  }
}
