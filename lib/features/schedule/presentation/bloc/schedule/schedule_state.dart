import 'package:equatable/equatable.dart';
import '../../../domain/entities/match.dart';

abstract class ScheduleState extends Equatable {
  const ScheduleState();

  @override
  List<Object?> get props => [];
}

class ScheduleInitial extends ScheduleState {}

class ScheduleLoading extends ScheduleState {}

class ScheduleLoaded extends ScheduleState {
  final List<Match> liveMatches;
  final List<Match> upcomingMatches;
  final List<Match> completedMatches;

  const ScheduleLoaded({
    required this.liveMatches,
    required this.upcomingMatches,
    required this.completedMatches,
  });

  @override
  List<Object?> get props => [liveMatches, upcomingMatches, completedMatches];
}

class ScheduleError extends ScheduleState {
  final String message;

  const ScheduleError(this.message);

  @override
  List<Object?> get props => [message];
}
