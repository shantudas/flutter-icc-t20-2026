import 'package:equatable/equatable.dart';
import '../../../domain/entities/player.dart';

abstract class StatisticsState extends Equatable {
  const StatisticsState();

  @override
  List<Object?> get props => [];
}

class StatisticsInitial extends StatisticsState {}

class StatisticsLoading extends StatisticsState {}

class StatisticsLoaded extends StatisticsState {
  final List<Player> topPlayers;

  const StatisticsLoaded({required this.topPlayers});

  @override
  List<Object?> get props => [topPlayers];
}

class StatisticsError extends StatisticsState {
  final String message;

  const StatisticsError(this.message);

  @override
  List<Object?> get props => [message];
}
