import 'package:equatable/equatable.dart';

class Team extends Equatable {
  final String id;
  final String name;
  final String flagPath;
  final int? position;
  final int? points;
  final int? played;
  final int? won;
  final int? lost;

  const Team({
    required this.id,
    required this.name,
    required this.flagPath,
    this.position,
    this.points,
    this.played,
    this.won,
    this.lost,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        flagPath,
        position,
        points,
        played,
        won,
        lost,
      ];
}
