import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:webxpertvelocity/utils/app_bar_widget.dart';
import 'package:webxpertvelocity/utils/app_string.dart';

import '../../common_widget/custom_text_field.dart';
import '../../controllers/podUploadController.dart';
import '../../utils/common_methods.dart';
import '../../utils/progress_button.dart';

class PodUploadScreen extends GetView<PodUploadController> {
  final PodUploadController controller = Get.put(PodUploadController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(
        titleText: AppString.podupload,
      ),
      body: Obx(() => SingleChildScrollView(
        child: Form(
          key: controller.quickformKey.value,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: CustomTextField(
                          hintText: AppString.docketNo,
                          controller: controller.docketNoController.value,
                          validator: (value) {
                            return Validators.validateFields(value,
                                "${AppString.please} ${AppString.enterDocketNo}!!");
                          }),
                    ),
                    const SizedBox(width: 10), // Add some spacing
                    OutlinedButton(
                      onPressed: () async {
                        print("Search Button Pressed!");
                        await controller.getDocketDetails();
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.blue, width: 1),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.all(10),
                      ),
                      child: const Icon(Icons.search,
                          size: 24, color: Colors.blue), // Search Icon
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 6.0, horizontal: 10.0),
                    child: Column(
                      children: [
                        buildCompactRow("THC", "${controller.docketNo.value}"),
                        buildCompactRow("Current Location", "${controller.cLOC.value}"),
                        buildCompactRow("Total Weight", "${controller.tOTWT.value}"),
                        buildCompactRow("Total Packages", "${controller.tOTPKG.value}"),
                        buildCompactRow("Vehicle No", "${controller.vehicleNo.value}"),
                        buildCompactRow("Status", "${controller.status.value}"),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8.0),
                Obx(() {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Stack(
                      children: [
                        controller.imgUrl.value.isEmpty
                            ? _placeholderWidget()
                            : _getImageWidget(controller.imgUrl.value),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: GestureDetector(
                            onTap: () {
                              print("Camera icon clicked!");
                              _showImagePickerDialog(context);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                shape: BoxShape.circle,
                              ),
                              padding: EdgeInsets.all(6),
                              child: Icon(Icons.camera_alt,
                                  color: Colors.white, size: 24),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 8.0),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: CustomProgressButton(
                      btnText: AppString.updatepod,
                      width: double.infinity / 1.5,
                      onTap: () async {
                        print("update pod");
                        await controller.finalPodUpdate(context,"${controller.imgUrl.value}");
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ))
    );
  }

  Widget buildCompactRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0), // Reduced spacing
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          Text(value,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue)),
        ],
      ),
    );
  }

  _showImagePickerDialog(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.camera, color: Colors.blue),
              title: Text("Take Photo"),
              onTap: () {
                Get.back();
                controller.pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library, color: Colors.green),
              title: Text("Choose from Gallery"),
              onTap: () {
                Get.back();
                controller.pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: Icon(Icons.cancel, color: Colors.red),
              title: Text("Cancel"),
              onTap: () => Get.back(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholderWidget() {
    return Container(
      height: 150,
      width: double.infinity,
      color: Colors.grey[300],
      child: Center(
        child: Icon(Icons.camera_alt, color: Colors.black54, size: 40),
      ),
    );
  }

  Widget _getImageWidget(String path) {
    print("🔹 Check image path: $path");
    controller.imgUrl.value = path;

    // Check if it's a valid network URL
    if (path.startsWith("http") || path.startsWith("https")) {
      return Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            height: 150,
            width: double.infinity,
            child: const Center(child: CircularProgressIndicator()),
          ),
          Image.network(
            path,
            height: 150,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const Center(child: CircularProgressIndicator());
            },
            errorBuilder: (context, error, stackTrace) => _placeholderWidget(),
          ),
        ],
      );
    }

    File file = File(path);
    if (file.existsSync()) {
      return Image.file(
        file,
        height: 150,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    }

    return _placeholderWidget();
  }


}
