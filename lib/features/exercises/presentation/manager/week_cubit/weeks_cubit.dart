// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/weeks_cat.dart';
import 'package:gyms/features/exercises/domain/use_cases/exercise_use_case.dart';

part 'weeks_state.dart';

class WeeksCubit extends Cubit<WeeksState> {
  ExerciseUseCase exerciseUseCase;
  WeeksCubit(this.exerciseUseCase) : super(ExerciseCatInitial());

  Future<void> getAllWeeks(String userId) async {
    emit(const FetchExerciseCatLoading());
    final result = await exerciseUseCase.callAllWeeksCat(userId);

    emit(result.fold(FetchExerciseCatFailed.new, FetchWeeksSuccessful.new));
  }
}
