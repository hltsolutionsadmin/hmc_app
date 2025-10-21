import '../../../data/model/authentication/rolesPost_model.dart';
import '../../repository/authentication/rolesPost_repository.dart';

class RolePostUsecase {
  final RolePostRepository repository;

  RolePostUsecase(this.repository);

  Future<RolePostModel> call() async {
    return await repository.rolePost();
  }
}
