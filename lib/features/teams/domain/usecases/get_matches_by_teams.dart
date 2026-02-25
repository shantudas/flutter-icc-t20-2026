import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../schedule/domain/entities/match.dart';
import '../../../schedule/domain/repositories/match_repository.dart';

@lazySingleton
class GetMatchesByTeams
    implements UseCase<List<Match>, GetMatchesByTeamsParams> {
  final MatchRepository repository;

  GetMatchesByTeams(this.repository);

  @override
  Future<Either<Failure, List<Match>>> call(
    GetMatchesByTeamsParams params,
  ) async {
    return await repository.getMatchesByTeams(params.teamIds);
  }
}

class GetMatchesByTeamsParams extends Equatable {
  final List<String> teamIds;

  const GetMatchesByTeamsParams({required this.teamIds});

  @override
  List<Object> get props => [teamIds];
}
