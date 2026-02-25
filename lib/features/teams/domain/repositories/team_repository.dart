import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/team.dart';

abstract class TeamRepository {
  Future<Either<Failure, List<Team>>> getAllTeams();
  Future<Either<Failure, List<Team>>> getFavoriteTeams();
  Future<Either<Failure, Unit>> toggleFavoriteTeam(String teamId);
}
