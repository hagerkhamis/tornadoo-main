import 'package:gyms/features/exercises/data/models/my_messages_model/videos.dart';

import '../../../domain/entities/exercises_entity.dart';

typedef AllExercisesList = List<ExercisesEntity>?;

class Exercises extends ExercisesEntity {
  const Exercises({
    super.id,
    super.memberId,
    super.weekNumber,
    super.dayNumber,
    super.exerciseId,
    super.rounds,
    super.repetitions,
    super.restPeriod,
    super.createdAt,
    super.deviceNumber,
    super.weight,
    super.exerciseName,
    super.exerciseDescription,
    super.imageUrl,
    super.videos,
  });

  factory Exercises.fromJson(Map<String, dynamic> json) => Exercises(
        id: json['id'],
        memberId: json['member_id'],
        weekNumber: json['week_number'],
        dayNumber: json['day_number'],
        exerciseId: json['exercise_id'],
        rounds: json['rounds'],
        repetitions: List<String>.from(json['repetitions'] ?? []),
        restPeriod: List<String>.from(json['rest_period'] ?? []),
        createdAt: json['created_at'],
        deviceNumber: List<String>.from(json['device_number'] ?? []),
        weight: List<String>.from(json['weight'] ?? []),
        exerciseName: json['exercise_name'],
        exerciseDescription: json['exercise_description'],
        imageUrl: json['image_url'],
        videos: json['videos'] != null
            ? List<VideosEntity>.from(
                json['videos'].map((v) => VideosModel.fromJson(v)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'member_id': memberId,
        'week_number': weekNumber,
        'day_number': dayNumber,
        'exercise_id': exerciseId,
        'rounds': rounds,
        'repetitions': repetitions,
        'rest_period': restPeriod,
        'created_at': createdAt,
        'device_number': deviceNumber,
        'weight': weight,
        'exercise_name': exerciseName,
        'exercise_description': exerciseDescription,
        'image_url': imageUrl,
        'videos': videos
            ?.map((v) {
              if (v is VideosModel) return v.toString();
              return null;
            })
            .where((e) => e != null)
            .toList(),
      };
}
