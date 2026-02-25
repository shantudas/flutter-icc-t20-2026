import 'package:equatable/equatable.dart';

abstract class MyGamesEvent extends Equatable {
  const MyGamesEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavoriteTeams extends MyGamesEvent {}

class LoadTeamMatches extends MyGamesEvent {
  final List<String> teamIds;

  const LoadTeamMatches(this.teamIds);

  @override
  List<Object?> get props => [teamIds];
}
