part of 'days_cubit.dart';

abstract class DaysState {
  const DaysState();
  List<Object> get props => [];
}

class DaysInitial extends DaysState {}

class FetchLoading extends DaysState {
  const FetchLoading();
}

class FetchDaysSuccessful extends DaysState {
  final AllDaysList? days;

  const FetchDaysSuccessful(this.days);
}

class FetchFailed extends DaysState {
  final String message;
  const FetchFailed(this.message);
}
