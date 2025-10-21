import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/constants/colors.dart';


class CustomButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback onPressed;
  final Widget? destinationPage;
  final bool isLoading;
  final Widget? loader;

  const CustomButton({
    super.key,
    required this.buttonText,
    required this.onPressed,
    this.destinationPage,
    this.isLoading = false,
    this.loader,
  });

  @override
  Widget build(BuildContext context) {
    final buttonContent = isLoading
        ? loader ?? const CupertinoActivityIndicator(color: Colors.white)
        : Text(
            buttonText,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          );

    return Center(
      child: Semantics(
        button: true,
        enabled: !isLoading,
        child: InkWell(
          onTap: isLoading
              ? null
              : () {
                  onPressed();
                  if (destinationPage != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => destinationPage!),
                    );
                  }
                },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            height: 52,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColor.PrimaryColor.withOpacity(0.95),
                  AppColor.PrimaryColor.withOpacity(0.85),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColor.PrimaryColor.withOpacity(0.3),
                  offset: const Offset(0, 6),
                  blurRadius: 12,
                ),
              ],
            ),
            alignment: Alignment.center,
            child: buttonContent,
          ),
        ),
      ),
    );
  }
}
