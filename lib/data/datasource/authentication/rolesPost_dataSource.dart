import 'package:dio/dio.dart';

import '../../../core/constants/api_constants.dart';
import '../../model/authentication/rolesPost_model.dart';

abstract class RolePostRemoteDatasource {
  Future<RolePostModel> RolePost();
}

class RolePostRemoteDataSourceImpl implements RolePostRemoteDatasource {
  final Dio client;

  RolePostRemoteDataSourceImpl({required this.client});

  @override
  Future<RolePostModel> RolePost() async {
    try {

      final response = await client.request(
        '$baseUrl$rolePostUrl',
        options: Options(method: 'PUT'),
      );

      print('Response: ${response.data}');

      if (response.statusCode == 200) {
        return RolePostModel.fromJson(response.data);
      } else {
        throw Exception('Failed to load RolePost data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Failed to load RolePost data: ${e.toString()}');
    }
  }
}
