import '../../domain/entities/match.dart';

class MatchModel extends Match {
  const MatchModel({
    required super.id,
    required super.tournament,
    required super.team1Name,
    required super.team1Flag,
    super.team1Score,
    required super.team2Name,
    required super.team2Flag,
    super.team2Score,
    required super.matchDate,
    required super.matchTime,
    required super.status,
    super.hasNotification,
    super.isFavorite,
    super.liveStatus,
    super.winnerText,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: json['id'],
      tournament: json['tournament'],
      team1Name: json['team1Name'],
      team1Flag: json['team1Flag'],
      team1Score: json['team1Score'],
      team2Name: json['team2Name'],
      team2Flag: json['team2Flag'],
      team2Score: json['team2Score'],
      matchDate: DateTime.parse(json['matchDate']),
      matchTime: json['matchTime'],
      status: json['status'],
      hasNotification: json['hasNotification'] ?? false,
      isFavorite: json['isFavorite'] ?? false,
      liveStatus: json['liveStatus'],
      winnerText: json['winnerText'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tournament': tournament,
      'team1Name': team1Name,
      'team1Flag': team1Flag,
      'team1Score': team1Score,
      'team2Name': team2Name,
      'team2Flag': team2Flag,
      'team2Score': team2Score,
      'matchDate': matchDate.toIso8601String(),
      'matchTime': matchTime,
      'status': status,
      'hasNotification': hasNotification,
      'isFavorite': isFavorite,
      'liveStatus': liveStatus,
      'winnerText': winnerText,
    };
  }
}
