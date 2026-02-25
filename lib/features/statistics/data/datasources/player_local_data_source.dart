import 'package:injectable/injectable.dart';
import '../models/player_model.dart';

abstract class PlayerLocalDataSource {
  Future<List<PlayerModel>> getTopPlayers();
  Future<List<PlayerModel>> getPlayersByCategory(String category);
}

@LazySingleton(as: PlayerLocalDataSource)
class PlayerLocalDataSourceImpl implements PlayerLocalDataSource {
  // From statistics_tab.dart - all player cards shown
  final List<PlayerModel> _allPlayers = [
    const PlayerModel(
      id: '1',
      rank: 1,
      name: 'Tim Seifert',
      country: 'New Zealand',
      points: 453,
      category: 'RN',
      imagePath: 'assets/images/players/tim_nz.webp',
    ),
    const PlayerModel(
      id: '2',
      rank: 2,
      name: 'Rahmanullah Gurbaz',
      country: 'Afghanistan',
      points: 331,
      category: 'RN',
      imagePath: 'assets/images/players/rahmanullah_afg.webp',
    ),
    const PlayerModel(
      id: '3',
      rank: 3,
      name: 'George Munsey',
      country: 'Scotland',
      points: 288,
      category: 'RN',
      imagePath: 'assets/images/players/george_sco.webp',
    ),
    const PlayerModel(
      id: '4',
      rank: 4,
      name: 'Sherfane Rutherford',
      country: 'Guyana',
      points: 279,
      category: 'RN',
      imagePath: 'assets/images/players/sherfane_guy.webp',
    ),
    const PlayerModel(
      id: '5',
      rank: 5,
      name: 'Jacob Graham Bethell',
      country: 'England',
      points: 263,
      category: 'RN',
      imagePath: 'assets/images/players/jacob_eng.webp',
    ),
  ];

  @override
  Future<List<PlayerModel>> getTopPlayers() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _allPlayers;
  }

  @override
  Future<List<PlayerModel>> getPlayersByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _allPlayers
        .where((player) => player.category == category)
        .toList();
  }
}
