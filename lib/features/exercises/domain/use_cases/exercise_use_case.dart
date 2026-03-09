import '../../data/data_sources/remote_data_source/all_exercises_remote_data_source.dart';
import '../entities/days_entity.dart';
import '../repositories/exercise_repo.dart';

abstract class UseCase<type, Param> {
  Future<AllDaysResponse> callAllDays(String catId, String userId);
  Future<AllWeeksResponse> callAllWeeksCat(String userId);
  Future<AllExercisesResponse> callAllExercises(
      String numId, String weekId, String userId);
}

class ExerciseUseCase extends UseCase<DaysEntity, void> {
  final ExerciseRepo exerciseRepository;
  ExerciseUseCase(this.exerciseRepository);
  @override
  Future<AllDaysResponse> callAllDays(String catId, String userId) async {
    return await exerciseRepository.fetchAllDays(catId, userId);
  }

  @override
  Future<AllWeeksResponse> callAllWeeksCat(String userId) async {
    return await exerciseRepository.fetchAllWeeks(userId);
  }

  @override
  Future<AllExercisesResponse> callAllExercises(
      String numId, String weekId, String userId) async {
    return await exerciseRepository.fetchAllExercises(numId, weekId, userId);
  }
}
