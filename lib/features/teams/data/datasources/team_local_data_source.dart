import 'package:injectable/injectable.dart';
import '../models/team_model.dart';

abstract class TeamLocalDataSource {
  Future<List<TeamModel>> getAllTeams();
  Future<List<TeamModel>> getFavoriteTeams();
  Future<void> toggleFavoriteTeam(String teamId);
}

@LazySingleton(as: TeamLocalDataSource)
class TeamLocalDataSourceImpl implements TeamLocalDataSource {
  // From my_games_tab.dart - favorite teams shown
  final List<String> _favoriteTeamIds = ['india', 'pakistan', 'netherlands', 'namibia', 'usa'];

  final List<TeamModel> _allTeams = [
    const TeamModel(
      id: 'india',
      name: 'India',
      flagPath: 'assets/images/flags/ind.png',
    ),
    const TeamModel(
      id: 'pakistan',
      name: 'Pakistan',
      flagPath: 'assets/images/flags/pak.png',
    ),
    const TeamModel(
      id: 'netherlands',
      name: 'Netherlands',
      flagPath: 'assets/images/flags/ned.png',
    ),
    const TeamModel(
      id: 'namibia',
      name: 'Namibia',
      flagPath: 'assets/images/flags/nam.png',
    ),
    const TeamModel(
      id: 'usa',
      name: 'USA',
      flagPath: 'assets/images/flags/usa.png',
    ),
    const TeamModel(
      id: 'australia',
      name: 'Australia',
      flagPath: 'assets/images/flags/aus.png',
    ),
    const TeamModel(
      id: 'england',
      name: 'England',
      flagPath: 'assets/images/flags/eng.png',
    ),
    const TeamModel(
      id: 'new_zealand',
      name: 'New Zealand',
      flagPath: 'assets/images/flags/nz.png',
    ),
    const TeamModel(
      id: 'south_africa',
      name: 'South Africa',
      flagPath: 'assets/images/flags/sa.png',
    ),
    const TeamModel(
      id: 'sri_lanka',
      name: 'Sri Lanka',
      flagPath: 'assets/images/flags/sl.png',
    ),
    const TeamModel(
      id: 'bangladesh',
      name: 'Bangladesh',
      flagPath: 'assets/images/flags/ban.png',
    ),
    const TeamModel(
      id: 'afghanistan',
      name: 'Afghanistan',
      flagPath: 'assets/images/flags/afg.png',
    ),
    const TeamModel(
      id: 'west_indies',
      name: 'West Indies',
      flagPath: 'assets/images/flags/wi.png',
    ),
    const TeamModel(
      id: 'scotland',
      name: 'Scotland',
      flagPath: 'assets/images/flags/sco.png',
    ),
    const TeamModel(
      id: 'nepal',
      name: 'Nepal',
      flagPath: 'assets/images/flags/nep.png',
    ),
    const TeamModel(
      id: 'canada',
      name: 'Canada',
      flagPath: 'assets/images/flags/can.png',
    ),
    const TeamModel(
      id: 'uae',
      name: 'United Arab Emirates',
      flagPath: 'assets/images/flags/uae.png',
    ),
    const TeamModel(
      id: 'italy',
      name: 'Italy',
      flagPath: 'assets/images/flags/ita.png',
    ),
    const TeamModel(
      id: 'zimbabwe',
      name: 'Zimbabwe',
      flagPath: 'assets/images/flags/zim.png',
    ),
  ];

  @override
  Future<List<TeamModel>> getAllTeams() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _allTeams;
  }

  @override
  Future<List<TeamModel>> getFavoriteTeams() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _allTeams
        .where((team) => _favoriteTeamIds.contains(team.id))
        .toList();
  }

  @override
  Future<void> toggleFavoriteTeam(String teamId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (_favoriteTeamIds.contains(teamId)) {
      _favoriteTeamIds.remove(teamId);
    } else {
      _favoriteTeamIds.add(teamId);
    }
  }
}
