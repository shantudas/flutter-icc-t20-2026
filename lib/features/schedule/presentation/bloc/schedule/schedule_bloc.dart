import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../domain/usecases/get_matches_by_date.dart';
import 'schedule_event.dart';
import 'schedule_state.dart';

@injectable
class ScheduleBloc extends Bloc<ScheduleEvent, ScheduleState> {
  final GetMatchesByDate getMatchesByDate;

  ScheduleBloc({
    required this.getMatchesByDate,
  }) : super(ScheduleInitial()) {
    on<LoadMatchesByDate>(_onLoadMatchesByDate);
  }

  Future<void> _onLoadMatchesByDate(
    LoadMatchesByDate event,
    Emitter<ScheduleState> emit,
  ) async {
    emit(ScheduleLoading());

    final result = await getMatchesByDate(
      GetMatchesByDateParams(date: event.date),
    );

    result.fold(
      (failure) => emit(const ScheduleError('Failed to load matches')),
      (matches) {
        final liveMatches =
            matches.where((m) => m.status == 'live').toList();
        final upcomingMatches =
            matches.where((m) => m.status == 'upcoming').toList();
        final completedMatches =
            matches.where((m) => m.status == 'completed').toList();

        emit(ScheduleLoaded(
          liveMatches: liveMatches,
          upcomingMatches: upcomingMatches,
          completedMatches: completedMatches,
        ));
      },
    );
  }
}
