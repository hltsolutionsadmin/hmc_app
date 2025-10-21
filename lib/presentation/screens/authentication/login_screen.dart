import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:himanesh_medical_center/core/constants/colors.dart';
import 'package:himanesh_medical_center/core/constants/img_const.dart';
import 'package:pinput/pinput.dart';

import '../../../components/custom_button.dart';
import '../../../core/constants/custom_snackbar.dart';
import '../../../core/injection.dart';
import '../../cubit/authentication/currentcustomer/get/current_customer_cubit.dart';
import '../../cubit/authentication/currentcustomer/get/current_customer_state.dart';
import '../../cubit/authentication/login/trigger_otp_cubit.dart';
import '../../cubit/authentication/login/trigger_otp_state.dart';
import '../../cubit/authentication/roles/rolesPost_cubit.dart';
import '../../cubit/authentication/roles/rolesPost_state.dart';
import '../../cubit/authentication/signin/sigin_cubit.dart';
import '../../cubit/authentication/signin/signin_state.dart';
import 'package:himanesh_medical_center/components/bottomTab.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController mobileNumberController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final FocusNode otpFocusNode = FocusNode();

  bool showOtpFields = false;
  String currentOtp = '';

  @override
  void dispose() {
    mobileNumberController.dispose();
    otpController.dispose();
    otpFocusNode.dispose();
    super.dispose();
  }

  void _submitOtp() {
    if (otpController.text.length == 6) {
      context.read<SignInCubit>().signIn(
            context,
            mobileNumberController.text,
            otpController.text,
            '',
          );
    } else {
      CustomSnackbars.showErrorSnack(
        context: context,
        title: "Invalid OTP",
        message: "Please enter a valid 6-digit OTP.",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return BlocProvider(
      create: (_) => sl<TriggerOtpCubit>(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<TriggerOtpCubit, TriggerOtpState>(
            listener: (context, state) {
              if (state is TriggerOtpLoading) {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) =>
                      const Center(child: CircularProgressIndicator()),
                );
              } else if (state is TriggerOtpLoaded ||
                  state is ResendOtpLoaded) {
                if (Navigator.of(context, rootNavigator: true).canPop()) {
                  Navigator.of(context, rootNavigator: true).pop();
                }
                setState(() {
                  showOtpFields = true;
                  otpController.text = '';
                  currentOtp = state is TriggerOtpLoaded
                      ? state.triggerOtpModel.otp ?? ''
                      : (state as ResendOtpLoaded).resendOtp.otp ?? '';
                });
                CustomSnackbars.showSuccessSnack(
                  context: context,
                  title: "OTP Sent",
                  message: "A new OTP has been sent to your number.",
                );
              } else if (state is TriggerOtpError) {
                if (Navigator.of(context, rootNavigator: true).canPop()) {
                  Navigator.of(context, rootNavigator: true).pop();
                }
                CustomSnackbars.showErrorSnack(
                  context: context,
                  title: "Error",
                  message: "Failed to send OTP.",
                );
              }
            },
          ),
          BlocListener<SignInCubit, SignInState>(
            listener: (context, state) {
              if (state is SignInLoading) {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) =>
                      const Center(child: CircularProgressIndicator()),
                );
              } else {
                if (Navigator.of(context, rootNavigator: true).canPop()) {
                  Navigator.of(context, rootNavigator: true).pop();
                }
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
              if (state is RolePostSuccess) {
                context
                    .read<CurrentCustomerCubit>()
                    .GetCurrentCustomer(context);
              }
            },
          ),
          BlocListener<CurrentCustomerCubit, CurrentCustomerState>(
            listener: (context, state) {
              if (state is CurrentCustomerLoaded) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const BottomTab()),
                );
              }
            },
          ),
        ],
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                // 🌿 Top Header Image
                Stack(
                  children: [
                    Container(
                      height: height * 0.65,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(laboratory),
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      top: 40,
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_ios_new,
                            color: Colors.white),
                      ),
                    ),
                  ],
                ),

                // 🌱 Curved Section
                Container(
                  transform: Matrix4.translationValues(0, -40, 0),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // 🪴 Welcome Text
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Welcome",
                            style: GoogleFonts.poppins(
                              fontSize: 26,
                              fontWeight: FontWeight.w600,
                              color: AppColor.PrimaryColor,
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Icon(Icons.eco, color: Colors.green, size: 24),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Login to your account",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // 📱 Mobile Field
                      TextField(
                        controller: mobileNumberController,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        decoration: InputDecoration(
                          hintText: "Enter Mobile Number",
                          prefixIcon: const Icon(Icons.phone_android),
                          counterText: "",
                          filled: true,
                          fillColor: const Color(0xFFF4F6F5),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          hintStyle:
                              GoogleFonts.poppins(color: Colors.grey.shade600),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 🔢 OTP Field
                      if (showOtpFields)
                        Column(
                          children: [
                            Pinput(
                              length: 6,
                              controller: otpController,
                              focusNode: otpFocusNode,
                              onCompleted: (_) => _submitOtp(),
                              defaultPinTheme: PinTheme(
                                width: 50,
                                height: 50,
                                textStyle: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF4F6F5),
                                  borderRadius: BorderRadius.circular(12),
                                  border:
                                      Border.all(color: Colors.green.shade100),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            CustomButton(
                              buttonText: "Verify & Continue",
                              onPressed: _submitOtp,
                            ),
                            const SizedBox(height: 14),
                            GestureDetector(
                              onTap: () {
                                context.read<TriggerOtpCubit>().resendOtp(
                                    context, mobileNumberController.text);
                              },
                              child: Text(
                                "Resend OTP",
                                style: GoogleFonts.poppins(
                                  color: Colors.green.shade700,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),

                      // 🌿 Send OTP Button
                      if (!showOtpFields)
                        BlocBuilder<TriggerOtpCubit, TriggerOtpState>(
                          builder: (context, state) {
                            return SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: CustomButton(buttonText: "Send Otp", onPressed: (){
                                if (mobileNumberController.text.length == 10) {
                                  context
                                      .read<TriggerOtpCubit>()
                                      .fetchOtp(context, mobileNumberController.text);
                                } else {
                                  CustomSnackbars.showErrorSnack(
                                    context: context,
                                    title: "Invalid Number",
                                    message:
                                        "Please enter a valid 10-digit mobile number.",
                                  );
                                }
                              }),
                            );
                          },
                        ),
                      const SizedBox(height: 25),

                      // 👣 Bottom
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Continue as Guest",
                          style: GoogleFonts.poppins(
                            color: AppColor.PrimaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
