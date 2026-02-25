import 'package:equatable/equatable.dart';
import '../../../../schedule/domain/entities/match.dart';
import '../../../domain/entities/team.dart';

abstract class MyGamesState extends Equatable {
  const MyGamesState();

  @override
  List<Object?> get props => [];
}

class MyGamesInitial extends MyGamesState {}

class MyGamesLoading extends MyGamesState {}

class MyGamesLoaded extends MyGamesState {
  final List<Team> favoriteTeams;
  final List<Match> teamMatches;

  const MyGamesLoaded({required this.favoriteTeams, required this.teamMatches});

  @override
  List<Object?> get props => [favoriteTeams, teamMatches];
}

class MyGamesError extends MyGamesState {
  final String message;

  const MyGamesError(this.message);

  @override
  List<Object?> get props => [message];
}
