import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/team.dart';
import '../../domain/repositories/team_repository.dart';
import '../datasources/team_local_data_source.dart';

@LazySingleton(as: TeamRepository)
class TeamRepositoryImpl implements TeamRepository {
  final TeamLocalDataSource localDataSource;

  TeamRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Team>>> getAllTeams() async {
    try {
      final teams = await localDataSource.getAllTeams();
      return Right(teams);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Team>>> getFavoriteTeams() async {
    try {
      final teams = await localDataSource.getFavoriteTeams();
      return Right(teams);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> toggleFavoriteTeam(String teamId) async {
    try {
      await localDataSource.toggleFavoriteTeam(teamId);
      return const Right(unit);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}
