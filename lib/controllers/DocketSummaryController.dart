import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:realm/realm.dart';

import '../database/RealmDatabaseModel.dart';
import '../utils/AppUrls.dart';
import '../utils/common_methods.dart';
import '../utils/preference_constant.dart';
import '../utils/preference_utils.dart';

class DocketSummaryController extends GetxController with GetSingleTickerProviderStateMixin{
  late Realm realm;
  RxList<DocketsBookRM> docketsList = <DocketsBookRM>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    databaseConfig();
  }

  databaseConfig() async {
    docketsList.clear();
    final config = Configuration.local(
        [DeliveryUpdateRM.schema, DocketsRM.schema,DocketsBookRM.schema],
        schemaVersion: AppUrls.databaseVersion,
        path: await absolutePath("webXTmsDB.realm"));
    realm = Realm(config);

    DateTime now = DateTime.now();
    String currentDate = DateFormat('dd/MM/yyyy').format(now);
    String previousDate = DateFormat('dd/MM/yyyy').format(now.subtract(Duration(days: 1)));

    /*var dktData = realm
        .all<DocketsBookRM>()
        .query(
        'uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}" AND (docketDate == "$currentDate" OR docketDate == "$previousDate")');
*/
    var dktData = realm
        .all<DocketsBookRM>()
        .query('uId == "${await PreferenceUtils().getStringPreference(PreferenceConstant.userName)}"');

    if(dktData.length != 0){
      docketsList.addAll(dktData);
    }
  }
}