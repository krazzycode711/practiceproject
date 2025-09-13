import 'dart:async';
import 'dart:io';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:realm/realm.dart';
import 'dart:convert';

import '../apiServices/api_data_source.dart';
import '../apiServices/api_error_handling.dart';
import '../apiServices/api_request.dart';
import '../database/RealmDatabaseModel.dart';
import '../model/BillingPartyModel.dart';
import '../model/ebDynamicField.dart';
import '../requestModel/customer_name_request.dart';
import '../utils/AppUrls.dart';
import '../utils/app_string.dart';
import '../utils/common_methods.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';

class EbBookController extends GetxController {
  RxInt currentPage = 0.obs;
  PageController pageController = PageController();
  RxMap<String, dynamic> formData = <String, dynamic>{}.obs;
  late APIResult result;
  RxBool isImageLoaded = true.obs;
  RxBool isDktLoading = false.obs;
  RxBool isContractPartyLoading = false.obs;
  RxBool isLoading = false.obs;
  List<GlobalKey<FormState>> formKeys = [];
  List<List<EbDynamicField>> pages = [];
  late Realm realm;


  final Map<String, dynamic> jsonData = json.decode(_jsonString);
  Map<String, TextEditingController> textControllers = {};

  Map<String, List<Map<String, String>>> dropdownDataMap = {};
  Map<String, List<Map<String, String>>> apiDropdownMap = {};
  // RxList<Map<String, String>> billingPartyList = <Map<String, String>>[].obs;


  final RxList<BillingParty> billingPartyList = <BillingParty>[].obs;
  // final RxMap<String, List<Map<String, dynamic>>> apiDropdownMap = <String, List<Map<String, dynamic>>>{}.obs;
  final Rx<BillingParty> selectedBillingParty = BillingParty().obs;
  final String defaultBillingPartyName = "";


  final RxList<PaybaseTypeDataRM> pbTypeList = <PaybaseTypeDataRM>[].obs;
  final RxList<MaterialDataRm> materialList = <MaterialDataRm>[].obs;
  final RxList<DestinationDataRm> destList = <DestinationDataRm>[].obs;
  final RxList<FromCityDataRm> fCityList = <FromCityDataRm>[].obs;
  final RxList<ToCityDataRm> tCityList = <ToCityDataRm>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    initializeFromJson(jsonData);

    await databaseConfig();

    await getBillingPartyTypeRequest();
    await getDataListFromRm();
  }

  initializeFromJson(Map<String, dynamic> json) {
    pages.clear();
    formKeys.clear();
    formData.clear();
    textControllers.clear();
    dropdownDataMap.clear();
    apiDropdownMap.clear();

    json.forEach((section, fields) {
      final pageFields = (fields as List)
          .map((e) => EbDynamicField.fromJson(e))
          .where((f) => f.generateControl)
          .toList();

      if (pageFields.isNotEmpty) {
        pages.add(pageFields);
        formKeys.add(GlobalKey<FormState>());

        for (var field in pageFields) {
          final fieldName = field.name;

          // Initialize form data
          if (!formData.containsKey(fieldName)) {
            formData[fieldName] = field.value ?? '';
          }

          // Initialize controllers
          if (field.type == 'text' ||
              field.type == 'number' ||
              field.type == 'mobile-number' ||
              field.type == 'date' ||
              field.type == 'datetimerpicker') {
            textControllers[fieldName] = TextEditingController(
              text: formData[fieldName]?.toString() ?? '',
            );
          }

          if (field.type == 'Staticdropdown') {
            print("check PB list :${pbTypeList.value.length}");
            final dropdownData = pbTypeList
                .map((item) => {
              'label': item.codeId ?? '',
              'value': item.codeDesc ?? '',
            }).toList();

            apiDropdownMap[fieldName] = dropdownData;

            final defaultValue = dropdownData.isNotEmpty ? dropdownData.first['value'] : null;

            if (defaultValue != null) {
              formData[fieldName] = defaultValue;
              if (textControllers.containsKey(fieldName)) {
                textControllers[fieldName]!.text = dropdownData.first['label'] ?? '';
              }
            }
          }

          if (field.type == 'dropdown') {
            // Convert RxList<BillingParty> to List<Map<String, String>>
            final dropdownData = billingPartyList
                .map((item) => {
              'label': item.customerName ?? '',
              'value': item.customerCode ?? '',
            }).toList();

            apiDropdownMap[fieldName] = dropdownData;

            final defaultValue = dropdownData.isNotEmpty ? dropdownData.first['value'] : null;

            if (defaultValue != null) {
              formData[fieldName] = defaultValue;
              if (textControllers.containsKey(fieldName)) {
                textControllers[fieldName]!.text = dropdownData.first['label'] ?? '';
              }
            }
          }
        }
      }
    });
  }

  initializeFromJson12(Map<String, dynamic> json) {
    pages.clear();
    formKeys.clear();
    formData.clear();
    textControllers.clear();

    json.forEach((section, fields) {
      final pageFields = (fields as List)
          .map((e) => EbDynamicField.fromJson(e))
          .where((f) => f.generateControl)
          .toList();

      if (pageFields.isNotEmpty) {
        pages.add(pageFields);
        formKeys.add(GlobalKey<FormState>());

        for (var field in pageFields) {
          if (!formData.containsKey(field.name)) {
            formData[field.name] = field.value ?? '';
          }

          if (field.type == 'text' ||
              field.type == 'number' ||
              field.type == 'mobile-number' ||
              field.type == 'date' ||
              field.type == 'datetimerpicker') {
            textControllers[field.name] = TextEditingController(
              text: formData[field.name]?.toString() ?? '',
            );
          }

          if (field.type == 'Staticdropdown' &&
              field.value is List &&
              field.value.isNotEmpty) {
            final defaultValue = field.value.first['value'].toString();
            formData[field.name] = defaultValue;

            if (textControllers.containsKey(field.name)) {
              textControllers[field.name]!.text = defaultValue;
            }
          }
        }
      }
    });
  }

  nextPage() {
    final ewayBillNo = formData['ewayBillNo']?.toString() ?? '';
    print("EwayBill No: $ewayBillNo");

    bindEwayBillDetails(ewayBillNo);

    if (currentPage.value < pages.length - 1) {
      currentPage++;
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      submitForm();
    }
  }

  previousPage() {
    if (currentPage.value > 0) {
      currentPage--;
      pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  submitForm() {
    debugPrint("Form Data: ${formData.toJson()}");
    Get.snackbar("Success", "Form submitted successfully");
  }

  bindEwayBillDetails(String ewayBillNo) async {
    print("Binding details for EwayBill: $ewayBillNo");

    Map<String, dynamic> req = {
      "companyCode":
      "${await PreferenceUtils().getIntPreference(PreferenceConstant.companyCode) ?? 0}",
      "EWBNo": "$ewayBillNo",
      "locCode":
      "${await PreferenceUtils().getStringPreference(PreferenceConstant.branchCode) ?? ""}",
      "userName":
      "${await PreferenceUtils().getStringPreference(PreferenceConstant.userCode) ?? ""}"
    };

    print("Request: $req");

    await ebDetailsApiCall(
      EwayBillRequest(request: req),
      ApiDataSource(),
      false,
      AppString.getEbDocket,
    );
  }

  ebDetailsApiCall(RemoteRequest remoteRequest, ApiDataSource apiDataSource,
      bool? isFormData, String? apiName) async {
    print("API request: $apiName");

    if (apiName == AppString.getEbDocket) {
      isDktLoading(true);
    } else if (apiName == AppString.contractParty) {
      isContractPartyLoading(true);
    } else {
      isLoading(true);
    }

    try {
      result = await apiDataSource.makeRequest(remoteRequest, apiName!,
          isFormData: isFormData!);

      if (result.statusCode == 200) {
        if (apiName == AppString.getEbDocket) {
          ewayBillDetailsRes(result: result);
        } else if (apiName == AppString.contractParty) {
          billingPartyResponse(result: result);
        }
      } else {
        CommonMethods.errorSnackBar(await response(result));
      }
    } on SocketException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } on TimeoutException {
      CommonMethods.errorSnackBar(InternetConnectionException());
    } catch (e) {
      print("Error while fetching docket details: $e");
    }

    if (apiName == AppString.getEbDocket) {
      isDktLoading(false);
    } else if (apiName == AppString.contractParty) {
      isContractPartyLoading(false);
    } else {
      isLoading(false);
    }
  }

  ewayBillDetailsRes({required APIResult result}) async {
    final response = result.data;
    print("API Response: ${result.data}");

    final Map<String, String> apiToFormFieldMap = {
      'ewbNo': 'ewayBillNo',
      'docNo': 'docketNumber',
      'docDate': 'docketDate',
      'fromPincode':
      '${await PreferenceUtils().getStringPreference(PreferenceConstant.branchCode) ?? ""}',
      'fromTrdName': 'billingParty',
      'fromPlace': 'fromCity',
      'toPlace': 'toCity',
      'fromTrdName': 'consignorName',
      'fromGstin': 'cnogst',
      'fromAddr1': 'cnoAddress',
      'toTrdName': 'consigneeName',
      'toGstin': 'cnegst',
      'toAddr1': 'cneAddress',
      'ewayBillDate': 'billDate',
      'validUpto': 'expiryDate',
      'totInvValue': 'invoiceNo',
      'VehiclListDetails.vehicleNo': 'vehicleNo',
    };

    apiToFormFieldMap.forEach((apiKey, formKey) {
      dynamic value;

      // Handle nested keys (like 'VehiclListDetails.vehicleNo')
      if (apiKey.contains('.')) {
        final parts = apiKey.split('.');
        dynamic temp = response;
        for (var part in parts) {
          if (temp is List) temp = temp.isNotEmpty ? temp[0] : null;
          temp = temp is Map && temp.containsKey(part) ? temp[part] : null;
        }
        value = temp;
      } else {
        value = response[apiKey];
      }

      if (value != null) {
        // 🎯 If it's a dynamic dropdown like 'billingParty'
        if (apiDropdownMap.containsKey(formKey)) {
          final dropdownList = apiDropdownMap[formKey]!;
          final matchedItem = dropdownList.firstWhere(
                (item) =>
            item['value']?.toString().toLowerCase().trim() ==
                value.toString().toLowerCase().trim() ||
                item['label']?.toString().toLowerCase().trim() ==
                    value.toString().toLowerCase().trim(),
            orElse: () => {},
          );

          if (matchedItem.isNotEmpty) {
            formData[formKey] = matchedItem['value'];
            if (textControllers.containsKey(formKey)) {
              textControllers[formKey]!.text = matchedItem['label'] ?? '';
            }
            print("Dropdown match for $formKey: ${matchedItem['label']} -> ${matchedItem['value']}");
          } else {
            print("No dropdown match found for $formKey: $value");
          }

        }
        // 🎯 If it's a static dropdown like 'Staticdropdown'
        else if (dropdownDataMap.containsKey(formKey)) {
          final staticList = dropdownDataMap[formKey]!;
          final matchedItem = staticList.firstWhere(
                (item) =>
            item['value']?.toString().toLowerCase().trim() ==
                value.toString().toLowerCase().trim() ||
                item['label']?.toString().toLowerCase().trim() ==
                    value.toString().toLowerCase().trim(),
            orElse: () => {},
          );

          if (matchedItem.isNotEmpty) {
            formData[formKey] = matchedItem['value'];
            if (textControllers.containsKey(formKey)) {
              textControllers[formKey]!.text = matchedItem['label'] ?? '';
            }
            print("StaticDropdown match for $formKey: ${matchedItem['label']} -> ${matchedItem['value']}");
          } else {
            print("No static dropdown match found for $formKey: $value");
          }

        }
        // 📝 Fallback for normal text fields
        else {
          formData[formKey] = value;
          if (textControllers.containsKey(formKey)) {
            textControllers[formKey]!.text = value.toString();
          }
          print("Set $formKey: $value");
        }
      }
    });

    update();
  }

  Future<void> getBillingPartyTypeRequest({String? searchVal}) async {
    int cCode = await PreferenceUtils()
        .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("onLoad Paybase :$cCode");

    Map<String, dynamic> requestBody = {
      "Action": "BillingParty",
      "Data": {"companyCode": cCode, "partyCode": ""}
    };

    billingPartyList.clear();

    await ebDetailsApiCall(
      BillingPartyRequest(request: requestBody),
      ApiDataSource(),
      false,
      AppString.contractParty,
    );
  }

  billingPartyResponse({required APIResult result}) {
    print("BillingParty Data :${result.data}");

    if (result.data["data"].isNotEmpty) {
      billingPartyList.clear(); // Clear existing list if needed

      result.data["data"].forEach((e) {
        billingPartyList.add(
          BillingParty(
            customerName: e['customerName'],
            pinCode: e['PinCode'],
            city: e['city'],
            state: e['state'],
            country: e['Country'],
            customerCode: e['customerCode'],
            companyCode: e['companyCode'],
          ),
        );
      });

      /// 👇 Create dropdown data for dynamic dropdown support
      apiDropdownMap['billingParty'] = billingPartyList
          .map((item) => {
        'label': item.customerName ?? '',
        'value': item.customerCode ?? '',
      }).toList();

      print("FromCity All: ${billingPartyList.length}");
      print("BillingParty Dropdown Data: ${apiDropdownMap['billingParty']}");
    }
  }

  getDataListFromRm() async {
    int cCode = await PreferenceUtils()
        .getIntPreference(PreferenceConstant.companyCode) ??
        0;
    print("Get Rm CompanyCode :${cCode}");

    pbTypeList.value = realm.query<PaybaseTypeDataRM>(
        "companyCode == '${cCode}'").toList();

    print("Total PB list: ${pbTypeList.length}");

  }

  databaseConfig() async {
    final config = Configuration.local([
      DeliveryUpdateRM.schema,
      DocketsRM.schema,
      DocketsBookRM.schema,
      PaybaseTypeDataRM.schema,
      MaterialDataRm.schema,
      BillingPartyDataRm.schema,
      FromCityDataRm.schema,
      DestinationDataRm.schema,
      ToCityDataRm.schema
    ],
        schemaVersion: AppUrls.databaseVersion,
        path: await absolutePath("webXTmsDB.realm"));
    realm = Realm(config);
  }
}

const String _jsonString = '''
{
  "ewayBillDetail": [
    {
      "name": "ewayBillNo",
      "label": "Eway Bill No",
      "placeholder": "Eway Bill No",
      "type": "mobile-number",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "maxlength": 12,
      "Validations": [
        {
          "name": "required",
          "message": "Eway Bill No is required"
        }
      ],
      "generatecontrol": true,
      "disable": false
    }
  ],
  "docketFields": [
    {
      "name": "docketNumber",
      "label": "DocketNo",
      "placeholder": "Enter Docket No",
      "type": "text",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "required",
          "message": "DocketNo required"
        }
      ],
      "functions": {
        "onChange": "docketValidation"
      },
      "additionalData": {
        "metaData": "Basic"
      }
    },
    {
      "name": "docketDate",
      "label": "Docket Date",
      "placeholder": "Docket Date",
      "type": "datetimerpicker",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "required",
          "message": "Docket Date required"
        }
      ],
      "functions": {
        "onDate": "changeInvoice"
      },
      "additionalData": {
        "maxDate": "maxDate",
        "metaData": "Basic"
      }
    },
    {
      "name": "payType",
      "label": "Payment Type",
      "placeholder": "Payment Type",
      "type": "Staticdropdown",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "value": "",
      "generatecontrol": true,
      "disable": false,
      "functions": {
        "onSelection": "onPaymentType"
      },
      "Validations": [
        {
          "name": "required",
          "message": "Payment Type is required"
        }
      ],
      "additionalData": {
        "showNameAndValue": true,
        "metaData": "Basic"
      }
    },
    {
      "name": "billingParty",
      "label": "Billing Party",
      "placeholder": "Billing Party",
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "functions": {
        "onModel": "getCustomer"
      },
      "Validations": [
        {
          "name": "required",
          "message": "Billing Party is required"
        },
        {
          "name": "autocomplete"
        },
        {
          "name": "invalidAutocompleteObject",
          "message": "Choose proper value"
        }
      ],
      "additionalData": {
        "metaData": "Basic",
        "showNameAndValue": true
      }
    },
    {
      "name": "origin",
      "label": "Origin",
      "placeholder": "Origin",
      "type": "text",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "Basic"
      }
    },
    {
      "name": "fromCity",
      "label": "From City",
      "placeholder": "From City",
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "required",
          "message": "From City is required"
        },
        {
          "name": "autocomplete"
        },
        {
          "name": "invalidAutocompleteObject",
          "message": "Choose proper value"
        }
      ],
      "functions": {
        "onModel": "getPincodeDetail"
      },
      "additionalData": {
        "metaData": "Basic",
        "showNameAndValue": true
      }
    },
    {
      "name": "toCity",
      "label": "To City",
      "placeholder": "To City",
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "required",
          "message": "To City is required"
        },
        {
          "name": "autocomplete"
        },
        {
          "name": "invalidAutocompleteObject",
          "message": "Choose proper value"
        }
      ],
      "functions": {
        "onModel": "getPincodeDetail",
        "onOptionSelect": "getPinCodeBasedOnCity"
      },
      "additionalData": {
        "metaData": "Basic",
        "showNameAndValue": true
      }
    },
    {
      "name": "destination",
      "label": "Destination",
      "placeholder": "Destination",
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "required",
          "message": "Destination is required"
        },
        {
          "name": "autocomplete"
        },
        {
          "name": "invalidAutocompleteObject",
          "message": "Choose proper value"
        }
      ],
      "functions": {
        "onModel": "destionationDropDown"
      },
      "additionalData": {
        "metaData": "Basic",
        "showNameAndValue": true
      }
    },
    {
      "name": "transMode",
      "label": "Transport Mode",
      "placeholder": "Transport Mode",
      "type": "Staticdropdown",
      "value": [
        {
          "name": "TransMode-1",
          "value": "0"
        },
        {
          "name": "TransMode-2",
          "value": "1"
        },
        {
          "name": "TransMode-3",
          "value": "2"
        }
      ],
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "functions": {
        "onSelection": "TransModeChanged"
      },
      "Validations": [
        {
          "name": "required",
          "message": "Transport Mode is required"
        }
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "Basic"
      }
    },
    {
      "name": "eddDate",
      "label": "EDDDate",
      "placeholder": "EDDDate",
      "type": "datetimerpicker",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        
      ],
      "functions": {
        "onDate": "changeInvoice"
      },
      "additionalData": {
        "minDate": ")",
        "metaData": "Basic"
      }
    },
    {
      "name": "pkgsType",
      "label": "PackagingType",
      "placeholder": "PackagingType",
      "type": "Staticdropdown",
      "value": [
        {
          "name": "pkgsType-1",
          "value": "0"
        },
        {
          "name": "pkgsType-2",
          "value": "1"
        },
        {
          "name": "pkgsType-3",
          "value": "2"
        }
      ],
      "Validations": [
        
      ],
      "generatecontrol": true,
      "disable": false,
      "functions": {
        "onSelection": "onPkgsType"
      },
      "additionalData": {
        "metaData": "Basic"
      }
    },
    {
      "name": "delivery_type",
      "label": "Delivery Type",
      "placeholder": "Delivery Type",
      "type": "Staticdropdown",
      "value": [
         {
          "name": "Delivery-1",
          "value": "0"
        },
        {
          "name": "Delivery-2",
          "value": "1"
        },
        {
          "name": "Delivery-3",
          "value": "2"
        }
      ],
      "Validations": [
        
      ],
      "generatecontrol": true,
      "disable": false,
      "additionalData": {
        "metaData": "Basic"
      }
    },
    {
      "name": "cnWinCsgn",
      "label": "walk in",
      "placeholder": "",
      "type": "toggle",
      "value": false,
      "generatecontrol": false,
      "disable": false,
      "functions": {
        
      },
      "Validations": [
        
      ],
      "additionalData": {
        "showNameAndValue": true,
        "metaData": "custom"
      }
    },
    {
      "name": "cnWinCsgne",
      "label": "walk in",
      "placeholder": "",
      "type": "toggle",
      "value": false,
      "generatecontrol": false,
      "disable": false,
      "functions": {
        
      },
      "Validations": [
        
      ],
      "additionalData": {
        "showNameAndValue": true,
        "metaData": "custom"
      }
    },
    {
      "name": "consignorName",
      "label": "Consignor Name",
      "placeholder": "Consignor Name & Code",
      "displayIndex": 1,
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "required",
          "message": "Consignor Name is required"
        },
        {
          "name": "autocomplete"
        },
        {
          "name": "invalidAutocompleteObject",
          "message": "Choose proper value"
        }
      ],
      "functions": {
        "onModel": "getCustomer",
        "onOptionSelect": "getConsignor",
        "onChange": "GetWalkingAutofill"
      },
      "additionalData": {
        "showNameAndValue": true,
        "metaData": "consignor"
      }
    },
    {
      "name": "ccontactNumber",
      "label": "Contact Number",
      "placeholder": "Contact Number",
      "displayIndex": 2,
      "type": "mobile-number",
      "value": "",
      "Validations": [
        {
          "name": "required",
          "message": "Contact Number is required"
        }
      ],
      "generatecontrol": true,
      "disable": false,
      "additionalData": {
        "metaData": "consignor"
      }
    },
    {
      "name": "calternateContactNo",
      "label": "Alternate Contact No",
      "placeholder": "Alternate Contact No",
      "displayIndex": 3,
      "type": "mobile-number",
      "value": "",
      "Validations": [
        
      ],
      "generatecontrol": true,
      "disable": false,
      "additionalData": {
        "metaData": "consignor"
      }
    },
    {
      "name": "cnoAddress",
      "label": "Consignor Address",
      "placeholder": "Consignor Address",
      "displayIndex": 4,
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "required",
          "message": "Consignor Address is required"
        }
      ],
      "functions": {
        
      },
      "additionalData": {
        "metaData": "consignor"
      }
    },
    {
      "name": "cnogst",
      "label": "Consignor GST Number",
      "placeholder": "Consignor GST Number",
      "displayIndex": 5,
      "type": "text",
      "value": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "pattern",
          "pattern": "^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}",
          "message": "Please enter valid GST Number alphanumeric characters like 01BZAHM6385P6Z2"
        },
        {
          "name": "required",
          "message": "Consignor GST Number is required"
        }
      ],
      "functions": {
        "onChange": "GetWalkingAutofill",
        "onModel": "validategst"
      },
      "additionalData": {
        "metaData": "consignor"
      }
    },
    {
      "name": "cnGovno",
      "label": "Government No",
      "placeholder": "Government No",
      "displayIndex": 6,
      "type": "text",
      "value": "",
      "generatecontrol": false,
      "disable": false,
      "Validations": [
        
      ],
      "functions": {
        
      },
      "additionalData": {
        "metaData": "consignor"
      }
    },
    {
      "name": "consigneeName",
      "label": "Consignee Name",
      "placeholder": "Consignee Name",
      "displayIndex": 1,
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "required",
          "message": "Consignee Name is required"
        },
        {
          "name": "autocomplete"
        },
        {
          "name": "invalidAutocompleteObject",
          "message": "Choose proper value"
        }
      ],
      "functions": {
        "onModel": "getCustomer",
        "onOptionSelect": "getConsignee",
        "onChange": "GetWalkingAutofill"
      },
      "additionalData": {
        "showNameAndValue": true,
        "metaData": "consignee"
      }
    },
    {
      "name": "cncontactNumber",
      "label": "Contact Number",
      "placeholder": "Contact Number",
      "displayIndex": 2,
      "type": "mobile-number",
      "value": "",
      "Validations": [
        {
          "name": "required",
          "message": "Contact Number is required"
        }
      ],
      "generatecontrol": true,
      "disable": false,
      "additionalData": {
        "metaData": "consignee"
      }
    },
    {
      "name": "cnalternateContactNo",
      "label": "Alternate Contact No",
      "placeholder": "Alternate Contact No",
      "displayIndex": 3,
      "type": "mobile-number",
      "value": "",
      "Validations": [
        
      ],
      "generatecontrol": true,
      "disable": false,
      "additionalData": {
        "metaData": "consignee"
      }
    },
    {
      "name": "cneAddress",
      "label": "Consignee Address",
      "placeholder": "Consignee Address",
      "displayIndex": 4,
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "required",
          "message": "Consignee Address is required"
        }
      ],
      "functions": {
        
      },
      "additionalData": {
        "metaData": "consignee"
      }
    },
    {
      "name": "cnegst",
      "label": "Consignee GST Number",
      "placeholder": "Consignee GST Number",
      "displayIndex": 5,
      "type": "text",
      "value": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "pattern",
          "pattern": "^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}",
          "message": "Please enter valid GST Number alphanumeric characters like 01BZAHM6385P6Z2"
        },
        {
          "name": "required",
          "message": "Consignee GST Number"
        }
      ],
      "functions": {
        "onChange": "GetWalkingAutofill",
        "onModel": "validatetogst"
      },
      "additionalData": {
        "metaData": "consignee"
      }
    },
    {
      "name": "cneGovno",
      "label": "Government No",
      "placeholder": "Government No",
      "displayIndex": 6,
      "type": "text",
      "value": "",
      "generatecontrol": false,
      "disable": false,
      "Validations": [
        
      ],
      "functions": {
        
      },
      "additionalData": {
        "metaData": "consignee"
      }
    },
    {
      "name": "contract",
      "label": "",
      "placeholder": "",
      "type": "",
      "value": "",
      "Validations": [
        
      ],
      "generatecontrol": false,
      "disable": false,
      "additionalData": {
        "metaData": "Basic"
      }
    }
  ],
  "invoiceDetail": [
    {
      "name": "ewayBillNo",
      "label": "Eway Bill No",
      "placeholder": "Eway Bill No",
      "type": "mobile-number",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "maxlength": 12,
      "Validations": [
        {
          "name": "pattern",
          "pattern": "^[0-9]{12}",
          "message": "Please enter a valid E-way Bill number. It must consist of exactly 12 digits."
        }
      ],
      "functions": {
        "onChange": "getEwayBill"
      },
      "additionalData": {
        "metaData": "invoiceDetail"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "billDate",
      "label": "Eway Bill Date",
      "placeholder": "Eway Bill Date",
      "type": "date",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        
      ],
      "additionalData": {
        "metaData": "invoiceDetail"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "expiryDate",
      "label": "Eway Bill Expiry Date",
      "placeholder": "Eway Bill Expiry Date",
      "type": "date",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        
      ],
      "additionalData": {
        "metaData": "invoiceDetail"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "invoiceNo",
      "label": "Invoice No",
      "placeholder": "Invoice No",
      "type": "text",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        {
          "name": "required",
          "message": "Invoice No is required"
        }
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "invoiceDetail"
      },
      "functions": {
        "onChange": "checkInvoiceExist"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "invoiceDate",
      "label": "Invoice Date",
      "placeholder": "Invoice Date",
      "type": "date",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        {
          "name": "required",
          "message": "Eway Bill Date is required"
        }
      ],
      "additionalData": {
        "metaData": "invoiceDetail"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "invoiceAmount",
      "label": "Invoice Amount (₹)",
      "placeholder": "Invoice Amount",
      "type": "number",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        {
          "name": "required",
          "message": "Invoice Amount is required"
        }
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "invoiceDetail"
      },
      "functions": {
        "onModel": "preventNegative",
        "onChange": "SetInvoiceData"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "length",
      "label": "Length",
      "placeholder": "Length",
      "type": "number",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        
      ],
      "functions": {
        "onModel": "SetInvoiceData",
        "onChange": "calucateCft"
      },
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "volumetric"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "breadth",
      "label": "Breadth",
      "placeholder": "Breadth",
      "type": "number",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        
      ],
      "functions": {
        "onModel": "SetInvoiceData",
        "onChange": "calucateCft"
      },
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "volumetric"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "height",
      "label": "Height",
      "placeholder": "Height",
      "type": "number",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        
      ],
      "functions": {
        "onModel": "SetInvoiceData",
        "onChange": "calucateCft"
      },
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "volumetric"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "noOfPackage",
      "label": "No Of Package",
      "placeholder": "No Of Package",
      "type": "mobile-number",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        {
          "name": "required",
          "message": "No of Package is required"
        }
      ],
      "functions": {
        "onModel": "SetInvoiceData",
        "keypress": "preventNegativeValue",
        "onChange": "calucateCft"
      },
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "invoiceDetail"
      },
      "maxlength": 4,
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "cftRatio",
      "label": "CFT Ratio",
      "placeholder": "CFT Ratio",
      "type": "number",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        {
          "name": "required",
          "message": "CFT Ratio is required"
        }
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "volumetric"
      },
      "functions": {
        "onChange": "calucateCft"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "cft",
      "label": "CFT Total",
      "placeholder": "CFT Total",
      "type": "text",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "volumetric"
      },
      "functions": {
        "onModel": ""
      },
      "generatecontrol": true,
      "disable": true
    },
    {
      "name": "actualWeight",
      "label": "Actual Weight (Kg)",
      "placeholder": "Actual Weight (Kg)",
      "type": "number",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        {
          "name": "required",
          "message": "Actual Weight is required"
        }
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "invoiceDetail"
      },
      "functions": {
        "onChange": "onChargedWeightChanged",
        "onModel": "preventNegative"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "cubWT",
      "label": "Cubic Weight",
      "placeholder": "Cubic Weight",
      "type": "number",
      "value": "0.00",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "invoiceDetail"
      },
      "functions": {
        "onModel": "preventNegative"
      },
      "generatecontrol": true,
      "disable": true
    },
    {
      "name": "chargedWeight",
      "label": "Charged Weight (Kg)",
      "placeholder": "Charged Weight (Kg)",
      "type": "number",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        {
          "name": "required",
          "message": "Charged Weight is required"
        }
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "invoiceDetail"
      },
      "functions": {
        "onChange": "onChargedWeightChanged",
        "onModel": "preventNegative"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "materialName",
      "label": "Material Name",
      "placeholder": "Material Name",
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        {
          "name": "autocomplete"
        },
        {
          "name": "invalidAutocompleteObject",
          "message": "Choose proper value"
        }
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "invoiceDetail"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "materialDensity",
      "label": "Material Density",
      "placeholder": "Material Density",
      "type": "Staticdropdown",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "value": [
        {
          "name": "Solid",
          "value": "Solid"
        },
        {
          "name": "Bulky",
          "value": "Bulky"
        },
        {
          "name": "Normal",
          "value": "Normal"
        }
      ],
      "Validations": [
        
      ],
      "functions": {
        "onSelection": "onMaterialDensity"
      },
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "invoiceDetail"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "pkgsTypeInv",
      "label": "Packaging Type",
      "placeholder": "Packaging Type",
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "Validations": [
        {
          "name": "autocomplete"
        },
        {
          "name": "invalidAutocompleteObject",
          "message": "Choose proper value"
        }
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "invoiceDetail"
      },
      "functions": {
        "onOptionSelect": "onPkgsType"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "isGSTExe",
      "label": "GST Exempt",
      "placeholder": "",
      "type": "toggle",
      "value": false,
      "generatecontrol": true,
      "disable": false,
      "functions": {
        "onChange": "onGSTExeChanged"
      },
      "Validations": [
        
      ],
      "additionalData": {
        "showNameAndValue": true,
        "metaData": "invoiceDetail"
      }
    },
    {
      "name": "cvunit",
      "label": "",
      "placeholder": "",
      "type": "",
      "value": "",
      "Validations": [
        
      ],
      "additionalData": {
        
      },
      "visible": false,
      "functions": {
        
      },
      "generatecontrol": false,
      "disable": false
    },
    {
      "name": "clength",
      "label": "",
      "placeholder": "",
      "type": "",
      "value": "",
      "visible": false,
      "Validations": [
        
      ],
      "additionalData": {
        
      },
      "functions": {
        
      },
      "generatecontrol": false,
      "disable": false
    },
    {
      "name": "cbreadth",
      "label": "",
      "placeholder": "",
      "type": "",
      "value": "",
      "visible": false,
      "Validations": [
        
      ],
      "additionalData": {
        
      },
      "functions": {
        
      },
      "generatecontrol": false,
      "disable": false
    },
    {
      "name": "cheight",
      "label": "",
      "placeholder": "",
      "type": "",
      "value": "",
      "visible": false,
      "Validations": [
        
      ],
      "additionalData": {
        
      },
      "functions": {
        
      },
      "generatecontrol": false,
      "disable": false
    },
    {
      "name": "f_vol",
      "label": "Volumetric",
      "placeholder": "Volumetric",
      "type": "",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": false,
      "disable": false,
      "functions": {
        "onChange": ""
      },
      "Validations": [
        
      ],
      "additionalData": {
        "metaData": "invoiceDetail"
      }
    }
  ],
  "freightDetails": [
    {
      "name": "freight_rate",
      "label": "Freight Rate (₹)",
      "placeholder": "Freight Rate",
      "type": "number",
      "value": "",
      "Validations": [
        {
          "name": "required",
          "message": "Freight Rate is required"
        }
      ],
      "additionalData": {
        "metaData": "freightDetails"
      },
      "functions": {
        "onModel": "preventNegative",
        "onChange": "calculateFreight"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "freightRatetype",
      "label": "Freight Rate type",
      "placeholder": "Freight Rate type",
      "type": "Staticdropdown",
      "value": [
        {
          "name": "freightRatetype-1",
          "value": "0"
        },
        {
          "name": "freightRatetype-2",
          "value": "1"
        },
        {
          "name": "freightRatetype-3",
          "value": "2"
        }
      ],
      "Validations": [
        
      ],
      "functions": {
        "onSelection": "calculateFreight"
      },
      "additionalData": {
        "metaData": "freightDetails"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "freight_amount",
      "label": "Freight Amount (₹)",
      "placeholder": "Freight Amount",
      "type": "number",
      "value": "",
      "Validations": [
        {
          "name": "required",
          "message": " Freight Amount is required"
        }
      ],
      "functions": {
        "onModel": "preventNegative",
        "onChange": "calculateFreight"
      },
      "additionalData": {
        "metaData": "freightDetails"
      },
      "generatecontrol": true,
      "disable": false
    },
    {
      "name": "otherAmount",
      "label": "Other Amount (₹)",
      "placeholder": "Other Amount",
      "type": "number",
      "value": 0.0,
      "Validations": [
        
      ],
      "generatecontrol": true,
      "functions": {
        "onModel": "preventNegative",
        "onChange": "calculateFreight"
      },
      "additionalData": {
        "metaData": "freightDetails"
      },
      "disable": true
    },
    {
      "name": "grossAmount",
      "label": "Gross Amount(₹)",
      "placeholder": "Gross Amount",
      "type": "number",
      "value": 0.0,
      "Validations": [
        
      ],
      "generatecontrol": true,
      "disable": true,
      "additionalData": {
        "metaData": "freightDetails"
      },
      "functions": {
        "onModel": "preventNegative",
        "onChange": "calculateFreight"
      }
    },
    {
      "name": "rcm",
      "label": "RCM",
      "placeholder": "RCM",
      "type": "Staticdropdown",
      "value": [
        {
          "name": "Yes",
          "value": "Y"
        },
        {
          "name": "No",
          "value": "N"
        }
      ],
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "functions": {
        "onSelection": "onRcmChange"
      },
      "Validations": [
        
      ],
      "additionalData": {
        "showNameAndValue": false,
        "metaData": "freightDetails"
      }
    },
    {
      "name": "sacName",
      "label": "SAC",
      "placeholder": "SAC",
      "type": "dropdown",
      "value": "",
      "filterOptions": "",
      "autocomplete": "",
      "displaywith": "",
      "generatecontrol": true,
      "disable": false,
      "Validations": [
        {
          "name": "invalidAutocompleteObject",
          "message": "Choose proper value"
        },
        {
          "name": "autocomplete"
        }
      ],
      "functions": {
        "onModel": "GetSacDetails",
        "onOptionSelect": "getSacRate"
      },
      "additionalData": {
        "showNameAndValue": true,
        "metaData": "Basic"
      }
    },
    {
      "name": "gstRate",
      "label": "GST Rate(%)",
      "placeholder": "GST Rate",
      "type": "number",
      "value": 0.0,
      "Validations": [
        
      ],
      "functions": {
        "onModel": "preventNegative",
        "onChange": "calculateRate"
      },
      "additionalData": {
        "metaData": "freightDetails"
      },
      "generatecontrol": true,
      "disable": true
    },
    {
      "name": "gstChargedAmount",
      "label": "GST Charged Amount (₹)",
      "placeholder": "GST Charged Amount",
      "type": "number",
      "value": 0.0,
      "Validations": [
        
      ],
      "additionalData": {
        "metaData": "freightDetails"
      },
      "generatecontrol": true,
      "disable": true,
      "functions": {
        "onModel": "preventNegative",
        "onChange": "calculateFreight"
      }
    },
    {
      "name": "gstAmount",
      "label": "GST Amount(₹)",
      "placeholder": "GST Amount",
      "type": "number",
      "value": 0.0,
      "Validations": [
        
      ],
      "additionalData": {
        "metaData": "freightDetails"
      },
      "generatecontrol": true,
      "disable": false,
      "functions": {
        "onModel": "preventNegative",
        "onChange": "calculateFreight"
      }
    },
    {
      "name": "totAmt",
      "label": "Grand Total Amount(₹)",
      "placeholder": "Grand Total Amount",
      "type": "number",
      "value": 0.0,
      "Validations": [
        
      ],
      "additionalData": {
        "metaData": "freightDetails"
      },
      "generatecontrol": true,
      "disable": true
    }
  ]
}
''';
