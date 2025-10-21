import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/usecase/authentication/rolesPost_usecase.dart';
import 'rolesPost_state.dart';

class RolePostCubit extends Cubit<RolePostState> {
  final RolePostUsecase rolePostUsecase;

  RolePostCubit(this.rolePostUsecase) : super(RolePostInitial());

  Future<void> postRole() async {
    emit(RolePostLoading());
    try {
      final result = await rolePostUsecase.call();
      emit(RolePostSuccess(result));
    } catch (e) {
      emit(RolePostFailure(e.toString()));
    }
  }
}
