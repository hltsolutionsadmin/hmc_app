import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:himanesh_medical_center/components/bottomTab.dart';
import 'package:himanesh_medical_center/components/custom_button.dart';
import 'package:himanesh_medical_center/core/constants/img_const.dart';
import 'package:himanesh_medical_center/presentation/cubit/authentication/signin/signin_state.dart';
import 'package:himanesh_medical_center/presentation/screens/authentication/login_screen.dart';
import 'package:pinput/pinput.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/custom_snackbar.dart';
import '../../cubit/authentication/currentcustomer/get/current_customer_cubit.dart';
import '../../cubit/authentication/currentcustomer/get/current_customer_state.dart';
import '../../cubit/authentication/login/trigger_otp_cubit.dart';
import '../../cubit/authentication/login/trigger_otp_state.dart';
import '../../cubit/authentication/roles/rolesPost_cubit.dart';
import '../../cubit/authentication/roles/rolesPost_state.dart';
import '../../cubit/authentication/signin/sigin_cubit.dart';

class OtpScreen extends StatefulWidget {
  final String otp;
  final String mobileNumber;
  final String fullName;
  String otpValue = '';

  OtpScreen({
    super.key,
    required this.mobileNumber,
    required this.otp,
    required this.fullName,
  }) {
    otpValue = otp;
  }

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpFieldController = TextEditingController();
  final FocusNode focusNode = FocusNode();

  @override
  void dispose() {
    otpFieldController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  // void _navigateBasedOnRole(BuildContext context, List<String>? roles) {
  //   context.read<CurrentCustomerCubit>().GetCurrentCustomer(context);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.White,
      body: SafeArea(
        child: MultiBlocListener(
          listeners: [
            BlocListener<SignInCubit, SignInState>(
              listener: (context, state) {
                if (state is SignInLoading) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) =>
                        const Center(child: CupertinoActivityIndicator()),
                  );
                } else {
                  Navigator.of(context, rootNavigator: true).pop();
                }

                if (state is SignInLoaded) {
                  context.read<RolePostCubit>().postRole();
                } else if (state is SignInError) {
                  CustomSnackbars.showErrorSnack(
                    context: context,
                    title: "Invalid OTP",
                    message: "Please enter a valid OTP.",
                  );
                }
              },
            ),
            BlocListener<RolePostCubit, RolePostState>(
              listener: (context, state) {
                if (state is RolePostLoading) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) =>
                        const Center(child: CupertinoActivityIndicator()),
                  );
                } else {
                  if (Navigator.of(context, rootNavigator: true).canPop()) {
                    Navigator.of(context, rootNavigator: true).pop();
                  }
                }

                if (state is RolePostSuccess) {
                  debugPrint("✅ Role posted: ${state.rolePostModel.role}");

                  // 🔥 After role success → Get current customer
                  context
                      .read<CurrentCustomerCubit>()
                      .GetCurrentCustomer(context);
                } else if (state is RolePostFailure) {
                  CustomSnackbars.showErrorSnack(
                    context: context,
                    title: "Error",
                    message: "Failed to post role.",
                  );
                }
              },
            ),


            BlocListener<TriggerOtpCubit, TriggerOtpState>(
              listener: (context, state) {
                if (state is TriggerOtpLoading) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) =>
                        const Center(child: CupertinoActivityIndicator()),
                  );
                }

                if (state is ResendOtpLoaded) {
                  if (Navigator.of(context, rootNavigator: true).canPop()) {
                    Navigator.of(context, rootNavigator: true)
                        .pop(); // Close dialog
                  }

                  setState(() => widget.otpValue = state.resendOtp.otp ?? '');

                  CustomSnackbars.showSuccessSnack(
                    context: context,
                    title: "OTP Resent",
                    message: "A new OTP has been sent to your number.",
                  );
                } else if (state is TriggerOtpError) {
                  if (Navigator.of(context, rootNavigator: true).canPop()) {
                    Navigator.of(context, rootNavigator: true)
                        .pop(); // Close dialog
                  }

                  CustomSnackbars.showErrorSnack(
                    context: context,
                    title: "Error",
                    message: "Failed to resend OTP.",
                  );
                }
              },
            ),

            BlocListener<CurrentCustomerCubit, CurrentCustomerState>(
              listener: (context, state) {
                if (state is CurrentCustomerLoaded) {
                  if (state.currentCustomerModel.skillrat == true) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const BottomTab()),
                    );
                  } else {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const BottomTab()),
                    );
                  }
                } else if (state is CurrentCustomerError) {
                  CustomSnackbars.showErrorSnack(
                    context: context,
                    title: "Error",
                    message: 'Failed to load your data.',
                  );
                }
              },
            ),

          ],
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    appLogo,
                    width: 150,
                    height: 150,
                  ),
                  const Text(
                    'Verify OTP 📩',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Sent to +91 ${widget.mobileNumber}',
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      );
                    },
                    child: Text(
                      'Change Number?',
                      style: TextStyle(
                        color: Colors.indigo.shade700,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Card-like Container
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        if (widget.otpValue.toLowerCase() != 'true' &&
                            widget.otpValue.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 6, horizontal: 12),
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              widget.otpValue,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 16),
                            ),
                          ),
                        _otpInput(),
                        const SizedBox(height: 28),
                        _buildVerifyButton(),
                        const SizedBox(height: 16),
                        _buildResendOtp(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _otpInput() {
    return Pinput(
      length: 6,
      controller: otpFieldController,
      focusNode: focusNode,
      onChanged: (val) => widget.otpValue = val,
      onCompleted: (val) {
        context.read<SignInCubit>().signIn(
              context,
              widget.mobileNumber,
              otpFieldController.text,
              widget.fullName,
            );
      },
      defaultPinTheme: PinTheme(
        width: 45,
        height: 45,
        textStyle: const TextStyle(
            fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),
        decoration: BoxDecoration(
          color: AppColor.White2,
          border: Border.all(color: const Color(0xFFBDC3C7)),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildVerifyButton() {
    return CustomButton(
      buttonText: 'Verify & Continue',
      onPressed: () {
        if (otpFieldController.text.length == 6) {
          context.read<SignInCubit>().signIn(
                context,
                widget.mobileNumber,
                otpFieldController.text,
                widget.fullName,
              );
        } else {
          CustomSnackbars.showErrorSnack(
            context: context,
            title: "Invalid OTP",
            message: "Please enter a valid 6-digit OTP.",
          );
        }
      },
    );
  }

  Widget _buildResendOtp() {
    return GestureDetector(
      onTap: () {
        context.read<TriggerOtpCubit>().resendOtp(context, widget.mobileNumber);
      },
      child: Text.rich(
        TextSpan(
          text: "Didn't receive OTP? ",
          style: const TextStyle(color: Colors.black54),
          children: [
            TextSpan(
              text: "Resend",
              style: TextStyle(
                color: Colors.indigo.shade700,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}
