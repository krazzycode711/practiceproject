import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/DocketDetailsScreenController.dart';
import '../../utils/App_Colors.dart';
import '../../utils/WebxStyle.dart';
import '../../utils/app_string.dart';

class ImagesUploadWidget extends StatelessWidget {
  ImagesUploadWidget({super.key});

  DocketDetailsScreenController controller =
  Get.put(DocketDetailsScreenController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: controller.imageListValue.isEmpty ? 0.0 : 6.0,
            ),
            Wrap(
              children: List.generate(
                controller.imageListValue.length,
                    (index) {
                  return imageContainer(
                    filePath: controller.imageListValue[index].file.path,
                    index: index,
                  );
                },
              ),
            ),
          ],
        ));
  }

  Widget imageContainer({required String filePath, required int index}) {
    return Wrap(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 10.0, bottom: 10.0),
          child: Stack(
            children: [
              Container(
                height: 65.0,
                width: 65.0,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.blueColor,
                  ),
                  borderRadius: BorderRadius.circular(8.0),
                  image: DecorationImage(
                    image: FileImage(
                      File(filePath),
                    ),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              Positioned(
                top: 2.0,
                right: 2.0,
                child: InkWell(
                  onTap: () {
                    controller.imageListValue.removeAt(index);
                  },
                  child: Container(
                    height: 16.0,
                    width: 16.0,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.blueColorr,
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.close,
                      size: 10.0,
                      color: AppColors.whiteColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Widget coomonImagePick(
    {required IconData icon,
      required void Function()? onTap}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      margin: EdgeInsets.fromLTRB(0, 25, 0, 0),
      height: 50.0,
      width: 74.0,
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.blueColor,
        ),
        borderRadius: BorderRadius.circular(5.0),
      ),
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            height: 4.0,
          ),
          Icon(
            icon,
            size: 38.0,
            color: AppColors.blueColor,
          ),
        ],
      ),
    ),
  );
}
