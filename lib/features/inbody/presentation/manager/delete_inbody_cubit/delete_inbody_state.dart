part of 'delete_inbody_cubit.dart';

abstract class DeleteInbodyState {
  const DeleteInbodyState();
  List<Object> get props => [];
}

class DeleteInbodyInitial extends DeleteInbodyState {}

class DeleteLoading extends DeleteInbodyState {
  const DeleteLoading();
}

class DeleteSuccessful extends DeleteInbodyState {
  final String? message;

  const DeleteSuccessful(this.message);
}

class DeleteFailed extends DeleteInbodyState {
  final String message;
  const DeleteFailed(this.message);
}
