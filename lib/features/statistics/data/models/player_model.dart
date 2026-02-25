import '../../domain/entities/player.dart';

class PlayerModel extends Player {
  const PlayerModel({
    required super.id,
    required super.rank,
    required super.name,
    required super.country,
    required super.points,
    required super.category,
    required super.imagePath,
  });

  factory PlayerModel.fromJson(Map<String, dynamic> json) {
    return PlayerModel(
      id: json['id'],
      rank: json['rank'],
      name: json['name'],
      country: json['country'],
      points: json['points'],
      category: json['category'],
      imagePath: json['imagePath'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'rank': rank,
      'name': name,
      'country': country,
      'points': points,
      'category': category,
      'imagePath': imagePath,
    };
  }
}
