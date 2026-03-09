import '../../domain/repositories/exercise_repo.dart';
import '../data_sources/remote_data_source/all_exercises_remote_data_source.dart';

class ExerciseRepositoryImp extends ExerciseRepo {
  final AllExercisesRemoteDataSource exerciseRemoteDataSource;

  ExerciseRepositoryImp(this.exerciseRemoteDataSource);

  @override
  Future<AllDaysResponse> fetchAllDays(String catId, String userId) async {
    var userData = await exerciseRemoteDataSource.fetchAllDays(catId, userId);

    return userData;
  }

  @override
  Future<AllWeeksResponse> fetchAllWeeks(String userId) async {
    var userData = await exerciseRemoteDataSource.fetchAllWeeks(userId);

    return userData;
  }

  @override
  Future<AllExercisesResponse> fetchAllExercises(
      String numId, String weekId, String userId) async {
    var userData =
        await exerciseRemoteDataSource.fetchAllExercises(numId, weekId, userId);

    return userData;
  }
}
