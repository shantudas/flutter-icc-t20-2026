import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/player.dart';

abstract class PlayerRepository {
  Future<Either<Failure, List<Player>>> getTopPlayers();
  Future<Either<Failure, List<Player>>> getPlayersByCategory(String category);
}
