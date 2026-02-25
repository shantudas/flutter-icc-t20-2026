import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/player.dart';
import '../repositories/player_repository.dart';

@lazySingleton
class GetTopPlayers implements UseCase<List<Player>, NoParams> {
  final PlayerRepository repository;

  GetTopPlayers(this.repository);

  @override
  Future<Either<Failure, List<Player>>> call(NoParams params) async {
    return await repository.getTopPlayers();
  }
}
