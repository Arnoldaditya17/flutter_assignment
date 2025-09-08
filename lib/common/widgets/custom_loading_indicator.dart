import 'package:flutter/material.dart';

import '../../core/constants/colors.dart';

class CustomLoadingIndicator extends StatelessWidget {
  final double size;
  final double strokeWidth;
  final Color color;
  final Color backgroundColor;

  const CustomLoadingIndicator({
    super.key,
    this.size = 40,
    this.strokeWidth = 2,
    this.color = D4MColors.primary,
    this.backgroundColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation(color),
        backgroundColor: backgroundColor,
      ),
    );
  }
}
