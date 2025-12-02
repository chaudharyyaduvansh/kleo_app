import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../engine/appprofile.dart';
import '../engine/appsession.dart';
import 'dark_theme.dart';
import 'light_theme.dart';

class ThemeController extends GetxController
{

  void toggleTheme() {
    if(AppSession.darkThemeIsSelected == false)
    {

      AppSession.darkThemeIsSelected = true;
      update();

    }else{
      AppSession.darkThemeIsSelected = false;
      update();
    }
    AppProfile.saveDataInInternalMemory();
    update();
  }

  ThemeData getCurrentTheme()
  {
    if(AppSession.darkThemeIsSelected == true)
    {
      return dark;
    }else{
      return light;
    }
  }
}