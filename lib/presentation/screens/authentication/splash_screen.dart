import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:himanesh_medical_center/components/bottomTab.dart';
import 'package:himanesh_medical_center/presentation/screens/authentication/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../cubit/authentication/currentcustomer/get/current_customer_cubit.dart';
import '../../cubit/authentication/currentcustomer/get/current_customer_state.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Animation setup
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();

    _initializeApp();
  }

  Future<void> _initializeApp() async {
    await Future.delayed(const Duration(seconds: 4)); // smooth intro
    await context.read<CurrentCustomerCubit>().GetCurrentCustomer(context);
  }

  void _navigateTo(Widget screen) {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, __, ___) => screen,
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CurrentCustomerCubit, CurrentCustomerState>(
      listener: (context, state) async {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('TOKEN') ?? '';
        if (state is CurrentCustomerLoaded) {
          final skillrat = state.currentCustomerModel.skillrat ?? false;
          final businessId = state.currentCustomerModel.b2BUnit?.id ?? 0;
          if (skillrat && token.isNotEmpty) {
            _navigateTo(BottomTab(businessId: businessId));
          } else {
            _navigateTo(const BottomTab());
          }
        } else if (state is CurrentCustomerError) {
          _navigateTo(const LoginScreen());
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // HMC logo text
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Color(0xFFC0C0C0), Color(0xFF3A7BD5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(bounds),
                  child: const Text(
                    "HMC",
                    style: TextStyle(
                      fontSize: 70,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Himanesh Medical Center",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 40),

                // Elegant loader
                Container(
                  height: 4,
                  width: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3A7BD5), Color(0xFFC0C0C0)],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
