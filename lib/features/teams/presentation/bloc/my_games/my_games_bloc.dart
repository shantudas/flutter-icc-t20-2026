import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../domain/usecases/get_favorite_teams.dart';
import '../../../domain/usecases/get_matches_by_teams.dart';
import 'my_games_event.dart';
import 'my_games_state.dart';

@injectable
class MyGamesBloc extends Bloc<MyGamesEvent, MyGamesState> {
  final GetFavoriteTeams getFavoriteTeams;
  final GetMatchesByTeams getMatchesByTeams;

  MyGamesBloc({
    required this.getFavoriteTeams,
    required this.getMatchesByTeams,
  }) : super(MyGamesInitial()) {
    on<LoadFavoriteTeams>(_onLoadFavoriteTeams);
    on<LoadTeamMatches>(_onLoadTeamMatches);
  }

  Future<void> _onLoadFavoriteTeams(
    LoadFavoriteTeams event,
    Emitter<MyGamesState> emit,
  ) async {
    emit(MyGamesLoading());

    final teamsResult = await getFavoriteTeams(NoParams());

    await teamsResult.fold(
      (failure) async =>
          emit(const MyGamesError('Failed to load favorite teams')),
      (teams) async {
        final teamIds = teams.map((t) => t.id).toList();
        final matchesResult =
            await getMatchesByTeams(GetMatchesByTeamsParams(teamIds: teamIds));

        matchesResult.fold(
          (failure) =>
              emit(const MyGamesError('Failed to load team matches')),
          (matches) => emit(MyGamesLoaded(
            favoriteTeams: teams,
            teamMatches: matches,
          )),
        );
      },
    );
  }

  Future<void> _onLoadTeamMatches(
    LoadTeamMatches event,
    Emitter<MyGamesState> emit,
  ) async {
    if (state is MyGamesLoaded) {
      final currentState = state as MyGamesLoaded;
      emit(MyGamesLoading());

      final matchesResult = await getMatchesByTeams(
        GetMatchesByTeamsParams(teamIds: event.teamIds),
      );

      matchesResult.fold(
        (failure) =>
            emit(const MyGamesError('Failed to load team matches')),
        (matches) => emit(MyGamesLoaded(
          favoriteTeams: currentState.favoriteTeams,
          teamMatches: matches,
        )),
      );
    }
  }
}
