part of 'exercise_cubit.dart';

abstract class ExerciseState {
  const ExerciseState();
  List<Object> get props => [];
}

class ExerciseInitial extends ExerciseState {}

class FetchExerciseLoading extends ExerciseState {
  const FetchExerciseLoading();
}

class FetchExerciseSuccessful extends ExerciseState {
  final AllExercisesList? exercies;

  const FetchExerciseSuccessful(this.exercies);
}

class FetchExerciseFailed extends ExerciseState {
  final String message;
  const FetchExerciseFailed(this.message);
}
