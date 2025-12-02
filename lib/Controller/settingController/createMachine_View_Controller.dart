import 'package:get/get.dart';

class CreateMachineController extends GetxController {

  var selectedValue1 = '1/2 Pint'.obs;
  var selectedValue2 = '1/2 Pint'.obs;
  var selectedValue3 = '1/2 Pint'.obs;
  var selectedValue4 = '1/2 Pint'.obs;
  var selectedValue5 = '1/2 Pint'.obs;
  var selectedValue6 = '1/2 Pint'.obs;


  void setSelectedValue1(String val) => selectedValue1.value = val;
  void setSelectedValue2(String val) => selectedValue2.value = val;
  void setSelectedValue3(String val) => selectedValue3.value = val;
  void setSelectedValue4(String val) => selectedValue4.value = val;
  void setSelectedValue5(String val) => selectedValue5.value = val;
  void setSelectedValue6(String val) => selectedValue6.value = val;


}
