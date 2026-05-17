import 'package:clinic_system/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color backgroundColor;

  final Color? borderColor;
  final bool icon;
  final Widget widget;

  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    this.backgroundColor = AppColors.primaryColor,
    this.borderColor,
    this.icon = false,
    required this.widget,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: EdgeInsets.symmetric(
          vertical: height * 0.022,
          horizontal: width * 0.01,
        ),
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            width: 1,
            color: borderColor ?? AppColors.primaryColor,
          ),
        ),
      ),
      onPressed: onPressed,
      child: widget,
    );
  }
}
