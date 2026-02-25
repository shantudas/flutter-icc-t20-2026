// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/schedule/data/datasources/match_local_data_source.dart'
    as _i317;
import '../../features/schedule/data/repositories/match_repository_impl.dart'
    as _i752;
import '../../features/schedule/domain/repositories/match_repository.dart'
    as _i1033;
import '../../features/schedule/domain/usecases/get_matches_by_date.dart'
    as _i520;
import '../../features/schedule/presentation/bloc/schedule/schedule_bloc.dart'
    as _i922;
import '../../features/statistics/data/datasources/player_local_data_source.dart'
    as _i915;
import '../../features/statistics/data/repositories/player_repository_impl.dart'
    as _i960;
import '../../features/statistics/domain/repositories/player_repository.dart'
    as _i835;
import '../../features/statistics/domain/usecases/get_top_players.dart'
    as _i286;
import '../../features/statistics/presentation/bloc/statistics/statistics_bloc.dart'
    as _i148;
import '../../features/teams/data/datasources/team_local_data_source.dart'
    as _i326;
import '../../features/teams/data/repositories/team_repository_impl.dart'
    as _i437;
import '../../features/teams/domain/repositories/team_repository.dart'
    as _i1065;
import '../../features/teams/domain/usecases/get_all_teams.dart' as _i220;
import '../../features/teams/domain/usecases/get_favorite_teams.dart' as _i797;
import '../../features/teams/domain/usecases/get_matches_by_teams.dart'
    as _i154;
import '../../features/teams/presentation/bloc/my_games/my_games_bloc.dart'
    as _i810;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i915.PlayerLocalDataSource>(
      () => _i915.PlayerLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i326.TeamLocalDataSource>(
      () => _i326.TeamLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i317.MatchLocalDataSource>(
      () => _i317.MatchLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i835.PlayerRepository>(
      () => _i960.PlayerRepositoryImpl(
        localDataSource: gh<_i915.PlayerLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i1065.TeamRepository>(
      () => _i437.TeamRepositoryImpl(
        localDataSource: gh<_i326.TeamLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i220.GetAllTeams>(
      () => _i220.GetAllTeams(gh<_i1065.TeamRepository>()),
    );
    gh.lazySingleton<_i797.GetFavoriteTeams>(
      () => _i797.GetFavoriteTeams(gh<_i1065.TeamRepository>()),
    );
    gh.lazySingleton<_i1033.MatchRepository>(
      () => _i752.MatchRepositoryImpl(
        localDataSource: gh<_i317.MatchLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i154.GetMatchesByTeams>(
      () => _i154.GetMatchesByTeams(gh<_i1033.MatchRepository>()),
    );
    gh.lazySingleton<_i520.GetMatchesByDate>(
      () => _i520.GetMatchesByDate(gh<_i1033.MatchRepository>()),
    );
    gh.lazySingleton<_i286.GetTopPlayers>(
      () => _i286.GetTopPlayers(gh<_i835.PlayerRepository>()),
    );
    gh.factory<_i922.ScheduleBloc>(
      () => _i922.ScheduleBloc(getMatchesByDate: gh<_i520.GetMatchesByDate>()),
    );
    gh.factory<_i810.MyGamesBloc>(
      () => _i810.MyGamesBloc(
        getFavoriteTeams: gh<_i797.GetFavoriteTeams>(),
        getMatchesByTeams: gh<_i154.GetMatchesByTeams>(),
      ),
    );
    gh.factory<_i148.StatisticsBloc>(
      () => _i148.StatisticsBloc(getTopPlayers: gh<_i286.GetTopPlayers>()),
    );
    return this;
  }
}
