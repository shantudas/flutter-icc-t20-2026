import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/match.dart';
import '../../domain/repositories/match_repository.dart';
import '../datasources/match_local_data_source.dart';

@LazySingleton(as: MatchRepository)
class MatchRepositoryImpl implements MatchRepository {
  final MatchLocalDataSource localDataSource;

  MatchRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Match>>> getMatchesByDate(DateTime date) async {
    try {
      final matches = await localDataSource.getMatchesByDate(date);
      return Right(matches);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Match>>> getLiveMatches() async {
    try {
      final matches = await localDataSource.getLiveMatches();
      return Right(matches);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Match>>> getUpcomingMatches() async {
    try {
      final matches = await localDataSource.getUpcomingMatches();
      return Right(matches);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Match>>> getCompletedMatches() async {
    try {
      final matches = await localDataSource.getCompletedMatches();
      return Right(matches);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Match>>> getMatchesByTeams(
      List<String> teamIds) async {
    try {
      final matches = await localDataSource.getMatchesByTeams(teamIds);
      return Right(matches);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}
