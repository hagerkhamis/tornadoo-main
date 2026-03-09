// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/days.dart';

import '../../../domain/use_cases/exercise_use_case.dart';

part 'days_state.dart';

class DaysCubit extends Cubit<DaysState> {
  ExerciseUseCase exerciseUseCase;
  DaysCubit(this.exerciseUseCase) : super(DaysInitial());

  Future<void> getAllDays(String catId, String userId) async {
    emit(const FetchLoading());
    final result = await exerciseUseCase.callAllDays(catId, userId);

    emit(result.fold(FetchFailed.new, FetchDaysSuccessful.new));
  }
}
