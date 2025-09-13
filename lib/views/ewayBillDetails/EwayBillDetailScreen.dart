import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';

import '../../common_widget/custom_text_field.dart';
import '../../controllers/ebBookControllerNew.dart';
import '../../utils/app_bar_widget.dart';
import '../../utils/app_string.dart';
import '../../utils/progress_button.dart';

class EwayBillDetailScreen extends GetView<EbBookControllerNew> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(
        titleText: AppString.ebBooking,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(8),
                children: [
                  CustomTextField(
                    headingTitle: 'Eway Bill No',
                    hintText: 'Enter Eway Bill No',
                    controller: controller.ewayBillNoController,
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                    value == null || value.isEmpty ? 'Eway Bill No is required' : null,
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: CustomProgressButton(
                  btnText: "Next",
                  width: double.infinity / 1.5,
                  onTap: () async {
                    print("Docket Book");
                    if (_formKey.currentState!.validate()) {
                      controller.nextStep();
                    }
                  },
                ),
              ),
            ),
            /*Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    controller.nextStep();
                  }
                },
                child: Text('Next'),
              ),
            ),*/
          ],
        ),
      ),
    );
  }
}