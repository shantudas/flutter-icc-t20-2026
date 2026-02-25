import 'package:equatable/equatable.dart';

abstract class ScheduleEvent extends Equatable {
  const ScheduleEvent();

  @override
  List<Object?> get props => [];
}

class LoadMatchesByDate extends ScheduleEvent {
  final DateTime date;

  const LoadMatchesByDate(this.date);

  @override
  List<Object?> get props => [date];
}
