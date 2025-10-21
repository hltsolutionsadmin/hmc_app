
import '../../../domain/repository/authentication/signup_repository.dart';
import '../../datasource/authentication/signup_remote_data_source.dart';
import '../../model/authentication/signup_model.dart';

class SignUpRepositoryImpl implements SignUpRepository {
  final SignUpRemoteDataSource remoteDataSource;

  SignUpRepositoryImpl({required this.remoteDataSource});

  @override
  Future<SignUpModel> getOtp(String mobileNumber) async {
    final model = await remoteDataSource.fetchOtp(mobileNumber);
    return SignUpModel(
      creationTime: model.creationTime,
      otp: model.otp,
    );
  }
}
