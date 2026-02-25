import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/match.dart';
import '../repositories/match_repository.dart';

@lazySingleton
class GetMatchesByDate implements UseCase<List<Match>, GetMatchesByDateParams> {
  final MatchRepository repository;

  GetMatchesByDate(this.repository);

  @override
  Future<Either<Failure, List<Match>>> call(GetMatchesByDateParams params) async {
    return await repository.getMatchesByDate(params.date);
  }
}

class GetMatchesByDateParams extends Equatable {
  final DateTime date;

  const GetMatchesByDateParams({required this.date});

  @override
  List<Object> get props => [date];
}
