import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/match.dart';

abstract class MatchRepository {
  Future<Either<Failure, List<Match>>> getMatchesByDate(DateTime date);
  Future<Either<Failure, List<Match>>> getLiveMatches();
  Future<Either<Failure, List<Match>>> getUpcomingMatches();
  Future<Either<Failure, List<Match>>> getCompletedMatches();
  Future<Either<Failure, List<Match>>> getMatchesByTeams(List<String> teamIds);
}
