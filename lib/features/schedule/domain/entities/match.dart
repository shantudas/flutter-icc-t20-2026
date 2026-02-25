import 'package:equatable/equatable.dart';

class Match extends Equatable {
  final String id;
  final String tournament;
  final String team1Name;
  final String team1Flag;
  final String? team1Score;
  final String team2Name;
  final String team2Flag;
  final String? team2Score;
  final DateTime matchDate;
  final String matchTime;
  final String status; // live, upcoming, completed
  final bool hasNotification;
  final bool isFavorite;
  final String? liveStatus; // e.g., "1 inning"
  final String? winnerText; // e.g., "Nepal won by 1 wicket"

  const Match({
    required this.id,
    required this.tournament,
    required this.team1Name,
    required this.team1Flag,
    this.team1Score,
    required this.team2Name,
    required this.team2Flag,
    this.team2Score,
    required this.matchDate,
    required this.matchTime,
    required this.status,
    this.hasNotification = false,
    this.isFavorite = false,
    this.liveStatus,
    this.winnerText,
  });

  @override
  List<Object?> get props => [
        id,
        tournament,
        team1Name,
        team1Flag,
        team1Score,
        team2Name,
        team2Flag,
        team2Score,
        matchDate,
        matchTime,
        status,
        hasNotification,
        isFavorite,
        liveStatus,
        winnerText,
      ];
}
