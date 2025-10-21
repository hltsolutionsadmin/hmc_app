import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../core/constants/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final bool isBack;
  final List<Widget>? actions;
  final bool isTitleCenter;

  const CustomAppBar({
    super.key,
    required this.title,
    this.onBackPressed,
    this.isBack = true,
    this.actions,
    this.isTitleCenter = false,
  });

  @override
  Widget build(BuildContext context) {
    final backIcon = Platform.isIOS ? CupertinoIcons.back : Icons.arrow_back;

    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 194, 218, 230).withOpacity(0.8),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Container(
          height: preferredSize.height,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              if (isBack)
                GestureDetector(
                  onTap: onBackPressed ?? () => Navigator.pop(context),
                  child: Icon(
                    backIcon,
                    color: AppColor.Black,
                    size: Platform.isIOS ? 24 : 28,
                  ),
                )
              else
                const SizedBox(width: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  textAlign: isTitleCenter ? TextAlign.center : TextAlign.start,
                  style: TextStyle(
                    color: AppColor.Black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (actions != null) ...actions!,
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
