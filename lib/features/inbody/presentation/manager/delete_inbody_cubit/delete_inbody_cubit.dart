// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';

import '../../../domain/use_cases/all_inbody_use_case.dart';

part 'delete_inbody_state.dart';

class DeleteInbodyCubit extends Cubit<DeleteInbodyState> {
  AllInbodyUseCase allInbodyUseCase;
  DeleteInbodyCubit(this.allInbodyUseCase) : super(DeleteInbodyInitial());

  Future<void> deleteInbody(String id) async {
    emit(const DeleteLoading());
    final result = await allInbodyUseCase.deleteInbody(id);

    emit(result.fold(DeleteFailed.new, DeleteSuccessful.new));
  }
}
