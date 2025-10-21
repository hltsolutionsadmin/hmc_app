import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../data/datasource/authentication/current_customer_remote_data_source.dart';
import '../data/datasource/authentication/rolesPost_dataSource.dart';
import '../data/datasource/authentication/signin_remote_data_source.dart';
import '../data/datasource/authentication/signup_remote_data_source.dart';
import '../data/datasource/authentication/trigger_otp_remote_data_source.dart';
import '../data/datasource/authentication/update_current_customer_dataSource.dart';
import '../data/repositoryImpl/authentication/current_customer_repository_impl.dart';
import '../data/repositoryImpl/authentication/rolesPost_repoImpl.dart';
import '../data/repositoryImpl/authentication/signin_repository_impl.dart';
import '../data/repositoryImpl/authentication/signup_repository_impl.dart';
import '../data/repositoryImpl/authentication/trigger_otp_repository_impl.dart';
import '../data/repositoryImpl/authentication/update_current_customer_repoImpl.dart';
import '../domain/repository/authentication/current_customer_repository.dart';
import '../domain/repository/authentication/rolesPost_repository.dart';
import '../domain/repository/authentication/signin_repository.dart';
import '../domain/repository/authentication/signup_repository.dart';
import '../domain/repository/authentication/trigger_otp_repository.dart';
import '../domain/repository/authentication/update_current_customer_repository.dart';
import '../domain/usecase/authentication/current_customer_usecase.dart';
import '../domain/usecase/authentication/rolesPost_usecase.dart';
import '../domain/usecase/authentication/signin_usecase.dart';
import '../domain/usecase/authentication/signup_usecase.dart';
import '../domain/usecase/authentication/trigger_otp_usecase.dart';
import '../domain/usecase/authentication/update_current_customer_usecase.dart';
import '../presentation/cubit/authentication/currentcustomer/get/current_customer_cubit.dart';
import '../presentation/cubit/authentication/currentcustomer/update/update_current_customer_cubit.dart';
import '../presentation/cubit/authentication/login/trigger_otp_cubit.dart';
import '../presentation/cubit/authentication/roles/rolesPost_cubit.dart';
import '../presentation/cubit/authentication/signUp/signup_cubit.dart';
import '../presentation/cubit/authentication/signin/sigin_cubit.dart';
import 'network/dio_client.dart';
import 'network/network_cubit.dart';
import 'network/network_service.dart';

final GetIt sl = GetIt.instance;

void init() {
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton(() => const FlutterSecureStorage());
  sl.registerLazySingleton(() => NetworkService());
  sl.registerLazySingleton<DioClient>(
    () => DioClient(sl<Dio>(), secureStorage: sl<FlutterSecureStorage>()),
  );

  //network
  sl.registerFactory<NetworkCubit>(() => NetworkCubit());

  sl.registerLazySingleton<TriggerOtpRemoteDataSource>(
    () => TriggerOtpRemoteDataSourceImpl(client: sl<DioClient>().dio),
  );
  sl.registerLazySingleton<TriggerOtpRepository>(
    () => TriggerOtpRepositoryImpl(
        remoteDataSource: sl<TriggerOtpRemoteDataSource>()),
  );
  sl.registerLazySingleton(
    () => TriggerOtpValidationUseCase(repository: sl<TriggerOtpRepository>()),
  );
  sl.registerFactory(() => TriggerOtpCubit(
        useCase: sl<TriggerOtpValidationUseCase>(),
        networkService: sl<NetworkService>(),
      ));

//signin

  sl.registerLazySingleton<SignInRemoteDataSource>(
    () => SignInRemoteDataSourceImpl(client: sl<DioClient>().dio),
  );
  sl.registerLazySingleton<SignInRepository>(
    () => SignInRepositoryImpl(remoteDataSource: sl<SignInRemoteDataSource>()),
  );
  sl.registerLazySingleton(
    () => SignInValidationUseCase(repository: sl<SignInRepository>()),
  );
  sl.registerFactory(() => SignInCubit(useCase: sl<SignInValidationUseCase>()));

  //currentcustomer

  sl.registerLazySingleton<CurrentCustomerRemoteDataSource>(
    () => CurrentCustomerRemoteDataSourceImpl(client: sl<DioClient>().dio),
  );
  sl.registerLazySingleton<CurrentCustomerRepository>(
    () => CurrentCustomerRepositoryImpl(
        remoteDataSource: sl<CurrentCustomerRemoteDataSource>()),
  );
  sl.registerLazySingleton(
    () => CurrentCustomerValidationUseCase(sl<CurrentCustomerRepository>()),
  );
  sl.registerFactory(() => CurrentCustomerCubit(
      sl<CurrentCustomerValidationUseCase>(), sl<NetworkService>()));



  //RolePost
  sl.registerLazySingleton<RolePostRemoteDatasource>(
    () => RolePostRemoteDataSourceImpl(client: sl<DioClient>().dio),
  );

  sl.registerLazySingleton<RolePostRepository>(
    () => RolePostRepoImpl(remoteDataSource: sl<RolePostRemoteDatasource>()),
  );
  sl.registerLazySingleton(
    () => RolePostUsecase(sl<RolePostRepository>()),
  );

  sl.registerFactory(() => RolePostCubit(sl<RolePostUsecase>()));

  //signup
  sl.registerLazySingleton<SignUpRemoteDataSource>(
    () => SignUpRemoteDataSourceImpl(client: sl<DioClient>().dio),
  );
  sl.registerLazySingleton<SignUpRepository>(
    () => SignUpRepositoryImpl(remoteDataSource: sl<SignUpRemoteDataSource>()),
  );
  sl.registerLazySingleton(
    () => SignUpValidationUseCase(repository: sl<SignUpRepository>()),
  );
  sl.registerFactory(() => SignUpCubit(
        useCase: sl<SignUpValidationUseCase>(),
        networkService: sl<NetworkService>(),
      ));

  //UpdateCurrentCustomer
  sl.registerLazySingleton<UpdateCurrentCustomerRemoteDatasource>(
    () =>
        UpdateCurrentCustomerRemoteDataSourceImpl(client: sl<DioClient>().dio),
  );
  sl.registerLazySingleton<UpdateCurrentCustomerRepository>(
    () => UpdateCurrentCustomerRepositoryImpl(
        remoteDatasource: sl<UpdateCurrentCustomerRemoteDatasource>()),
  );
  sl.registerLazySingleton(
    () => UpdateCurrentCustomerUseCase(
        repository: sl<UpdateCurrentCustomerRepository>()),
  );
  sl.registerFactory(() => UpdateCurrentCustomerCubit(
        useCase: sl<UpdateCurrentCustomerUseCase>(),
      ));

}
