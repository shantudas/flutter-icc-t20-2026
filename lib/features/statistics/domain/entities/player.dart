import 'package:equatable/equatable.dart';

class Player extends Equatable {
  final String id;
  final int rank;
  final String name;
  final String country;
  final int points;
  final String category; // e.g., "RN" (Runs)
  final String imagePath;

  const Player({
    required this.id,
    required this.rank,
    required this.name,
    required this.country,
    required this.points,
    required this.category,
    required this.imagePath,
  });

  @override
  List<Object?> get props => [
        id,
        rank,
        name,
        country,
        points,
        category,
        imagePath,
      ];
}
