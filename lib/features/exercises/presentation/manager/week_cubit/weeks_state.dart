part of 'weeks_cubit.dart';

abstract class WeeksState {
  const WeeksState();
  List<Object> get props => [];
}

class ExerciseCatInitial extends WeeksState {}

class FetchExerciseCatLoading extends WeeksState {
  const FetchExerciseCatLoading();
}

class FetchWeeksSuccessful extends WeeksState {
  final AllWeeksList? weeks;

  const FetchWeeksSuccessful(this.weeks);
}

class FetchExerciseCatFailed extends WeeksState {
  final String message;
  const FetchExerciseCatFailed(this.message);
}
