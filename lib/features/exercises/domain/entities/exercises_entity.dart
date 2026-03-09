import 'package:equatable/equatable.dart';

class ExercisesEntity extends Equatable {
  final String? id;
  final String? memberId;
  final String? weekNumber;
  final String? dayNumber;
  final String? exerciseId;
  final int? rounds;
  final List<String>? repetitions;
  final List<String>? restPeriod;
  final String? createdAt;
  final List<String>? deviceNumber;
  final List<String>? weight;
  final String? exerciseName;
  final String? exerciseDescription;
  final String? imageUrl;
  final List<VideosEntity>? videos;

  const ExercisesEntity(
      {this.id,
      this.memberId,
      this.weekNumber,
      this.dayNumber,
      this.exerciseId,
      this.rounds,
      this.repetitions,
      this.restPeriod,
      this.createdAt,
      this.deviceNumber,
      this.weight,
      this.exerciseName,
      this.exerciseDescription,
      this.imageUrl,
      this.videos});

  @override
  List<Object?> get props => [
        id,
        memberId,
        weekNumber,
        dayNumber,
        exerciseId,
        rounds,
        repetitions,
        restPeriod,
        createdAt,
        deviceNumber,
        weight,
        exerciseName,
        exerciseDescription,
        imageUrl,
        videos
      ];
}

class VideosEntity extends Equatable {
  final String? id;
  final String? googleDriveDirect;

  const VideosEntity({this.id, this.googleDriveDirect});

  @override
  List<Object?> get props => [
        id,
        googleDriveDirect,
      ];
}
