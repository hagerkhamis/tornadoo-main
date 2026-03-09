import 'package:hive/hive.dart';

part 'exercise_entry.g.dart';

@HiveType(typeId: 21)
class ExerciseEntry extends HiveObject {
  @HiveField(0)
  String exerciseId;

  @HiveField(1)
  int setNumber;

  @HiveField(2)
  int repetitions;

  @HiveField(3)
  double weight;

  @HiveField(4)
  int restTime;

  ExerciseEntry({
    required this.exerciseId,
    required this.setNumber,
    required this.repetitions,
    required this.weight,
    required this.restTime,
  });
}
