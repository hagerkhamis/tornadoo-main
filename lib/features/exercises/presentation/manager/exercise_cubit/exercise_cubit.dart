// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/exercise.dart';

import '../../../domain/use_cases/exercise_use_case.dart';

part 'exercise_state.dart';

class ExerciseCubit extends Cubit<ExerciseState> {
  ExerciseUseCase exerciseUseCase;
  ExerciseCubit(this.exerciseUseCase) : super(ExerciseInitial());

  Future<void> getAllExercise(
      String numId, String weekId, String userId) async {
    emit(const FetchExerciseLoading());
    final result =
        await exerciseUseCase.callAllExercises(numId, weekId, userId);

    emit(result.fold(FetchExerciseFailed.new, FetchExerciseSuccessful.new));
  }
}
