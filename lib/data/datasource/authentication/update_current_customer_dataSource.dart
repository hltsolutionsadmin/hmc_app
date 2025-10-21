import 'dart:io';
import 'package:dio/dio.dart';

import '../../../core/constants/api_constants.dart';
import '../../model/authentication/update_current_customer_model.dart';

abstract class UpdateCurrentCustomerRemoteDatasource {
  Future<UpdateCurrentCustomerModel> updateCurrentCustomer({
    required Map<String, dynamic> payload,
  });
}

class UpdateCurrentCustomerRemoteDataSourceImpl
    implements UpdateCurrentCustomerRemoteDatasource {
  final Dio client;

  UpdateCurrentCustomerRemoteDataSourceImpl({required this.client});

  @override
  Future<UpdateCurrentCustomerModel> updateCurrentCustomer({
    required Map<String, dynamic> payload,
  }) async {
    try {
      print("Payload received: $payload");
      print("mediaFiles: ${payload['mediaFiles']?.runtimeType}");

      final formDataMap = <String, dynamic>{};

      for (final key in [
        'fullName',
        'email',
        'fcmToken',
        'gender',
        'newUser',
        'skillrat',
        'businessId',
        'rollNumber',
        'qualification',
        'startYear',
        'endYear',
        'currentYear'
      ]) {
        if (payload.containsKey(key) && payload[key] != null) {
          formDataMap[key] = payload[key];
        }
      }

      if (payload['profilePicture'] is File) {
        final file = payload['profilePicture'] as File;
        formDataMap['profilePicture'] = await MultipartFile.fromFile(
          file.path,
          filename: 'profile.jpg',
        );
      }

      if (payload['mediaFiles'] is File) {
        final file = payload['mediaFiles'] as File;
        formDataMap['mediaFiles'] = await MultipartFile.fromFile(
          file.path,
          filename: 'id_card.jpg',
        );
      }

      final formData = FormData.fromMap(formDataMap);
      print('FormData: $formData');
      final response = await client.put(
        '$baseUrl$updateCurrentCustomerUrl',
        data: formData,
        options: Options(headers: {
          'Content-Type': 'multipart/form-data',
        }),
      );

      print('Response: ${response.data}');

      if (response.statusCode == 200) {
        return UpdateCurrentCustomerModel.fromJson(response.data);
      } else {
        throw Exception('Failed to update customer: ${response.statusCode}');
      }
    } catch (e, stack) {
      print('Error updating customer: $e\n$stack');
      throw Exception('Failed to update customer: $e');
    }
  }
}
