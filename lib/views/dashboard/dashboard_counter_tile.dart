import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../common_widget/counter_animation_widget.dart';
import '../../utils/App_Colors.dart';
import '../../utils/WebxStyle.dart';
import '../../utils/image_path.dart';

class DashboardCounterTile extends StatelessWidget {
  const DashboardCounterTile(
      {required this.color,
      required this.count,
      required this.svgPath,
      required this.title,
      super.key});

  final Color color;
  final String title;
  final int count;
  final String svgPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 7),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              title,
              style: WebxStyle.blackRegular18.copyWith(
                fontSize: 17,
                color: AppColors.whiteColor,
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  ImagePath.delivery,
                  height: 50,
                  color: AppColors.whiteColor,
                ),
                /*CounterAnimationWidget(
                  begin: 0,
                  end: count,
                  duration: 1,
                  textStyle: WebxStyle.blackBold14
                      .copyWith(fontSize: 22, color: AppColors.whiteColor),
                )*/
              ],
            ),
          ),
        ],
      ),
    );
  }
}
