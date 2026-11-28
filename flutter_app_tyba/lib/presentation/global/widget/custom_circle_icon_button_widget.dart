import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';

class CustomCircleIconButtonWidget extends StatelessWidget {
  const CustomCircleIconButtonWidget({
    super.key,
    this.bgColor,
    this.iconColor,
    this.icon,
    this.padding,
    this.disabledBgColor,
    required this.onPressed,
    this.size = 45,
  });

  final Color? bgColor;
  final Color? disabledBgColor;
  final Color? iconColor;
  final IconData? icon;
  final EdgeInsetsGeometry? padding;
  final Function()? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    final sizeCalculated = Size(size, size);

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: Size.zero,
        // padding: padding ?? EdgeInsets.all(16),
        padding: .zero,
        backgroundColor: bgColor,
        disabledBackgroundColor: disabledBgColor,
        fixedSize: sizeCalculated,
      ),
      onPressed: onPressed,
      child: Icon(
        icon ?? Icons.add,
        size: sizeCalculated.shortestSide * 0.6,
        color: iconColor ?? AppColors.onPrimary,
      ),
    );
  }
}
