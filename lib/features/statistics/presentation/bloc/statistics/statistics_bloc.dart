import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../domain/usecases/get_top_players.dart';
import 'statistics_event.dart';
import 'statistics_state.dart';

@injectable
class StatisticsBloc extends Bloc<StatisticsEvent, StatisticsState> {
  final GetTopPlayers getTopPlayers;

  StatisticsBloc({
    required this.getTopPlayers,
  }) : super(StatisticsInitial()) {
    on<LoadTopPlayers>(_onLoadTopPlayers);
  }

  Future<void> _onLoadTopPlayers(
    LoadTopPlayers event,
    Emitter<StatisticsState> emit,
  ) async {
    emit(StatisticsLoading());

    final result = await getTopPlayers(NoParams());

    result.fold(
      (failure) => emit(const StatisticsError('Failed to load top players')),
      (players) => emit(StatisticsLoaded(topPlayers: players)),
    );
  }
}
