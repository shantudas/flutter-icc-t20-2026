import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/team.dart';
import '../repositories/team_repository.dart';

@lazySingleton
class GetFavoriteTeams implements UseCase<List<Team>, NoParams> {
  final TeamRepository repository;

  GetFavoriteTeams(this.repository);

  @override
  Future<Either<Failure, List<Team>>> call(NoParams params) async {
    return await repository.getFavoriteTeams();
  }
}
