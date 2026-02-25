import 'package:injectable/injectable.dart';
import '../models/match_model.dart';

abstract class MatchLocalDataSource {
  Future<List<MatchModel>> getMatchesByDate(DateTime date);
  Future<List<MatchModel>> getLiveMatches();
  Future<List<MatchModel>> getUpcomingMatches();
  Future<List<MatchModel>> getCompletedMatches();
  Future<List<MatchModel>> getMatchesByTeams(List<String> teamIds);
}

@LazySingleton(as: MatchLocalDataSource)
class MatchLocalDataSourceImpl implements MatchLocalDataSource {
  // Mock data based on existing UI
  final List<MatchModel> _allMatches = [
    // Live Match - Feb 18 (from schedule_tab.dart _buildDefaultView)
    MatchModel(
      id: '1',
      tournament: 'T20 World Cup. 2026. Group stage. Group D',
      team1Name: 'South Africa',
      team1Flag: 'assets/images/flags/sa.png',
      team1Score: '0/0',
      team2Name: 'United Arab Emirates',
      team2Flag: 'assets/images/flags/uae.png',
      team2Score: '29/0 (2.5 ov)',
      matchDate: DateTime(2026, 2, 18),
      matchTime: '16:00',
      status: 'live',
      hasNotification: true,
      isFavorite: false,
      liveStatus: '1 inning',
    ),
    // Pre-match - Feb 18 (from schedule_tab.dart _buildDefaultView)
    MatchModel(
      id: '2',
      tournament: 'T20 World Cup. 2026. Group stage. Group A',
      team1Name: 'Pakistan',
      team1Flag: 'assets/images/flags/pak.png',
      team2Name: 'Namibia',
      team2Flag: 'assets/images/flags/nam.png',
      matchDate: DateTime(2026, 2, 18),
      matchTime: '15:30',
      status: 'upcoming',
      hasNotification: true,
      isFavorite: false,
    ),
    MatchModel(
      id: '3',
      tournament: 'T20 World Cup. 2026. Group stage. Group A',
      team1Name: 'India',
      team1Flag: 'assets/images/flags/ind.png',
      team2Name: 'Netherlands',
      team2Flag: 'assets/images/flags/ned.png',
      matchDate: DateTime(2026, 2, 18),
      matchTime: '19:10',
      status: 'upcoming',
      hasNotification: false,
      isFavorite: false,
    ),
    // Completed matches - Feb 17 (from schedule_tab.dart _buildResultsView)
    MatchModel(
      id: '4',
      tournament: 'T20 World Cup. 2026. Group stage. Group C',
      team1Name: 'Scotland',
      team1Flag: 'assets/images/flags/sco.png',
      team1Score: '170/7',
      team2Name: 'Nepal',
      team2Flag: 'assets/images/flags/nep.png',
      team2Score: '171/3',
      matchDate: DateTime(2026, 2, 17),
      matchTime: '19:00',
      status: 'completed',
      hasNotification: false,
      isFavorite: false,
      winnerText: 'Nepal won by 7 wickets',
    ),
    MatchModel(
      id: '5',
      tournament: 'T20 World Cup. 2026. Group stage. Group D',
      team1Name: 'New Zealand',
      team1Flag: 'assets/images/flags/nz.png',
      team1Score: '176/2',
      team2Name: 'Canada',
      team2Flag: 'assets/images/flags/can.png',
      team2Score: '173/4',
      matchDate: DateTime(2026, 2, 17),
      matchTime: '11:00',
      status: 'completed',
      hasNotification: false,
      isFavorite: false,
      winnerText: 'New Zealand won by 3 runs',
    ),
    // Future matches - Feb 19 (from schedule_tab.dart _buildPreMatchView)
    MatchModel(
      id: '6',
      tournament: 'T20 World Cup. 2026. Group stage. Group C',
      team1Name: 'West Indies',
      team1Flag: 'assets/images/flags/wi.png',
      team2Name: 'Italy',
      team2Flag: 'assets/images/flags/ita.png',
      matchDate: DateTime(2026, 2, 19),
      matchTime: '11:30',
      status: 'upcoming',
      hasNotification: true,
      isFavorite: false,
    ),
    MatchModel(
      id: '7',
      tournament: 'T20 World Cup. 2026. Group stage. Group B',
      team1Name: 'Sri Lanka',
      team1Flag: 'assets/images/flags/sl.png',
      team2Name: 'Zimbabwe',
      team2Flag: 'assets/images/flags/zim.png',
      matchDate: DateTime(2026, 2, 19),
      matchTime: '15:30',
      status: 'upcoming',
      hasNotification: false,
      isFavorite: false,
    ),
  ];

  @override
  Future<List<MatchModel>> getMatchesByDate(DateTime date) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _allMatches.where((match) {
      return match.matchDate.year == date.year &&
          match.matchDate.month == date.month &&
          match.matchDate.day == date.day;
    }).toList();
  }

  @override
  Future<List<MatchModel>> getLiveMatches() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _allMatches.where((match) => match.status == 'live').toList();
  }

  @override
  Future<List<MatchModel>> getUpcomingMatches() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _allMatches.where((match) => match.status == 'upcoming').toList();
  }

  @override
  Future<List<MatchModel>> getCompletedMatches() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _allMatches.where((match) => match.status == 'completed').toList();
  }

  @override
  Future<List<MatchModel>> getMatchesByTeams(List<String> teamIds) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _allMatches.where((match) {
      final team1Id = match.team1Name.toLowerCase().replaceAll(' ', '_');
      final team2Id = match.team2Name.toLowerCase().replaceAll(' ', '_');
      return teamIds.contains(team1Id) || teamIds.contains(team2Id);
    }).toList();
  }
}
