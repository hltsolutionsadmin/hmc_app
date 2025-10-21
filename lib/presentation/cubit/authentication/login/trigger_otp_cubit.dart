import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/custom_snackbar.dart';
import '../../../../core/network/network_helper.dart';
import '../../../../core/network/network_service.dart';
import '../../../../domain/usecase/authentication/trigger_otp_usecase.dart';
import 'trigger_otp_state.dart';

class TriggerOtpCubit extends Cubit<TriggerOtpState> {
  final TriggerOtpValidationUseCase useCase;
  final NetworkService networkService;

  TriggerOtpCubit({required this.useCase, required this.networkService})
      : super(TriggerOtpInitial());

  Future<void> fetchOtp(BuildContext context, String mobileNumber) async {
    bool isConnected = await networkService.hasInternetConnection();
    print(isConnected);

    if (!isConnected) {
      CustomSnackbars.showErrorSnack(
        context: context,
        title: 'Alert',
        message: 'Please check Internet Connection',
      );
      return;
    }

    if (mobileNumber.isEmpty) {
      CustomSnackbars.showErrorSnack(
        context: context,
        title: 'Attention',
        message: 'Please enter a mobile number',
      );
      return;
    } else if (mobileNumber.length < 10) {
      CustomSnackbars.showErrorSnack(
        context: context,
        title: 'Attention',
        message: 'Please enter a valid mobile number',
      );
      return;
    }

    try {
      emit(TriggerOtpLoading());
      final otpEntity = await useCase(mobileNumber);
      emit(TriggerOtpLoaded(otpEntity));

      final otpValue =
          otpEntity.otp?.isNotEmpty == true ? otpEntity.otp! : 'true';

      // ✅ Navigation removed. UI will show OTP fields based on TriggerOtpLoaded state.
      print('OTP response received and stored in state: $otpValue');
    } catch (e) {
      print('error in trigger otp: $e');

      if (e.toString().contains('404')) {
        CustomSnackbars.showErrorSnack(
          context: context,
          title: 'Register First',
          message: 'You are not registered yet. Please sign up first.',
        );
      } else {
        CustomSnackbars.showErrorSnack(
          context: context,
          title: 'Error',
          message: 'Failed to load OTP data',
        );
      }

      emit(TriggerOtpError('Failed to load OTP data: ${e.toString()}'));
    }
  }

  Future<void> resendOtp(BuildContext context, String mobileNumber) async {
    bool isConnected = await NetworkHelper.checkInternetAndShowSnackbar(
      context: context,
      networkService: networkService,
    );
    if (!isConnected) return;

    try {
      final otpEntity = await useCase(mobileNumber);
      emit(ResendOtpLoaded(otpEntity));

      if (otpEntity.creationTime?.isNotEmpty == true) {
        final otpValue =
            otpEntity.otp?.isNotEmpty == true ? otpEntity.otp! : 'true';
        print('Resent OTP: $otpValue');
      } else {
        CustomSnackbars.showErrorSnack(
          context: context,
          title: 'Alert',
          message: 'Something went wrong, please try again later',
        );
      }
    } catch (e) {
      print('Error in resend OTP: $e');
    }
  }
}
