import 'package:flutter/material.dart';

class LoadingIndicator extends StatelessWidget {
  final double? height;
  final double? width;
  final double? strokeWidth;
  final Color? color;
  const LoadingIndicator({
    super.key,
    this.height = 20,
    this.width = 20,
    this.color = Colors.white,
    this.strokeWidth = 2,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: CircularProgressIndicator(color: color, strokeWidth: strokeWidth),
    );
  }
}
