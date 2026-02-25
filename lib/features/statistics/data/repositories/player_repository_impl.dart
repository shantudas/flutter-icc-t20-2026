import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/player.dart';
import '../../domain/repositories/player_repository.dart';
import '../datasources/player_local_data_source.dart';

@LazySingleton(as: PlayerRepository)
class PlayerRepositoryImpl implements PlayerRepository {
  final PlayerLocalDataSource localDataSource;

  PlayerRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Player>>> getTopPlayers() async {
    try {
      final players = await localDataSource.getTopPlayers();
      return Right(players);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Player>>> getPlayersByCategory(
      String category) async {
    try {
      final players = await localDataSource.getPlayersByCategory(category);
      return Right(players);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}
