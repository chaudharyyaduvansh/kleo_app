import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:kleo/main.dart';

class MachinepageViewController extends GetxController {
  String MachineListApiUrl = "beer/admin/machine_list";
  final MachineList = [].obs;
  @override
  void onInit()
  {
    fatchMachineListRequest();
  }
  Future<void>fatchMachineListRequest () async
  {
    Map< String,dynamic>dataDic = <String,dynamic>{};
    //dataDic["MachineId"] = "ank00018";
    //dataDic["Address"]= "Haridwar ";
    Map<String,dynamic>response = await MyApp.appEngine.apiManager.apiPostByDynamic(dataDic, MachineListApiUrl, "FatchMachineList", true, "", "");
    if (kDebugMode) {
      print(response);
    }
    if ( response["status"] == "M0000"){
      MachineList.value = response["data"];
    }
   else
    {
      MachineList.value.clear();
    }
  }

}
