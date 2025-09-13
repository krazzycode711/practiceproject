import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../utils/App_Colors.dart';

// class ShimmerWidget extends StatelessWidget {
//   const ShimmerWidget(
//       { this.child, this.height, this.width, super.key});
//   final Widget? child;
//   final double? height;
//   final double? width;
//   @override
//   Widget build(BuildContext context) {
//     return Shimmer.fromColors(
//       baseColor: Colors.grey[400]!,
//       highlightColor: Colors.grey[300]!,
//       child: SizedBox(height: height, width: width, child: child),
//     );
//   }
// }

class ShimmerWidget extends StatelessWidget {
  const ShimmerWidget({
    this.child,
    this.height,
    this.width,
    this.radius,
    this.color,
    this.isContentAlailable = false,
    this.margin,
    this.customBorderRadius,
    super.key,
  });
  final Widget? child;
  final double? height;
  final double? width;
  final double? radius;
  final Color? color;
  final bool isContentAlailable;
  final EdgeInsetsGeometry? margin;
  final BorderRadiusGeometry? customBorderRadius;
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.withOpacity(0.5),
      highlightColor: Colors.grey[100]!,
      child: Container(
        margin: margin,
        decoration: BoxDecoration(
          color: isContentAlailable
              ? AppColors.blackColor.withOpacity(0.5)
              : AppColors.whiteColor,
          borderRadius: customBorderRadius ??
              (radius == null ? null : BorderRadius.circular(radius!)),
        ),
        height: height,
        width: width,
        child: child,
      ),
    );
  }
}
