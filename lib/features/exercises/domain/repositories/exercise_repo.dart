import '../../data/data_sources/remote_data_source/all_exercises_remote_data_source.dart';

abstract class ExerciseRepo {
  Future<AllDaysResponse> fetchAllDays(
    String catId,
    String userId,
  );

  Future<AllWeeksResponse> fetchAllWeeks(
    String userId,
  );

  Future<AllExercisesResponse> fetchAllExercises(
    String numId,
    String weekId,
    String userId,
  );
}
