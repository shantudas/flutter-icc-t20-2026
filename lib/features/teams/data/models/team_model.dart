import '../../domain/entities/team.dart';

class TeamModel extends Team {
  const TeamModel({
    required super.id,
    required super.name,
    required super.flagPath,
    super.position,
    super.points,
    super.played,
    super.won,
    super.lost,
  });

  factory TeamModel.fromJson(Map<String, dynamic> json) {
    return TeamModel(
      id: json['id'],
      name: json['name'],
      flagPath: json['flagPath'],
      position: json['position'],
      points: json['points'],
      played: json['played'],
      won: json['won'],
      lost: json['lost'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'flagPath': flagPath,
      'position': position,
      'points': points,
      'played': played,
      'won': won,
      'lost': lost,
    };
  }
}
