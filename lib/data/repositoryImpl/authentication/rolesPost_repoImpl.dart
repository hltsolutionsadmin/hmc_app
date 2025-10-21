
import '../../../domain/repository/authentication/rolesPost_repository.dart';
import '../../datasource/authentication/rolesPost_dataSource.dart';
import '../../model/authentication/rolesPost_model.dart';

class RolePostRepoImpl implements RolePostRepository {
  final RolePostRemoteDatasource remoteDataSource;

  RolePostRepoImpl({required this.remoteDataSource});

  @override
  Future<RolePostModel> rolePost() async {
    try {
      final model = await remoteDataSource.RolePost(
      );
      return RolePostModel(
        message: model.message,
        role: model.role,
      );
    } catch (e) {
      throw Exception('Failed to fetch payment approval: ${e.toString()}');
    }
  }
}
