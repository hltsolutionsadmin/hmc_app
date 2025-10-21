
import '../../../domain/repository/authentication/update_current_customer_repository.dart';
import '../../datasource/authentication/update_current_customer_dataSource.dart';
import '../../model/authentication/update_current_customer_model.dart';

class UpdateCurrentCustomerRepositoryImpl implements UpdateCurrentCustomerRepository {
  final UpdateCurrentCustomerRemoteDatasource remoteDatasource;

  UpdateCurrentCustomerRepositoryImpl({required this.remoteDatasource});

  @override
  Future<UpdateCurrentCustomerModel> updateCurrentCustomer(Map<String, dynamic> payload) {
    return remoteDatasource.updateCurrentCustomer(payload: payload);
  }
}
