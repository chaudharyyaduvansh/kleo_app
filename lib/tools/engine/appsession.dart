import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSession {
  static String appVersion = "1.0.0";
  static String packageName = "";
  static String appDomain = "";
  static String reviseAppVersion = "0";
  static String myDeviceName = "Device";
  static String myMobileNumber = "";
  static String myJWBearerToken = "";
  static String myPublicIp = "";
  static String myDeviceType = "";
  static String myDeviceUniqueId = "";
  static String myDeviceOSVersion = "";
  static String myTimezone = "Asia/Dubai";
  static String myDeviceToken = "53635635637637373t377736";
  static String userToken = "";
  static String userJWTToken = "";
  static String networkType = "wifi";
  static String myTerminalId = "";
  static int iAmOnline = 0;

  //static final beerPhoto = "".obs;
  static String appName = "Unattended";
  static bool darkThemeIsSelected = false;


  static int pourBeerWaitingTimer = 7;

  static double vatPercentage = 20;
  static final machineDic = <String,dynamic>{}.obs;
  static Color appBarThemeColor = const Color.fromRGBO(255, 224, 129, 1);
  static final cartDic = <String,dynamic>{}.obs;
  static int  sessionPin = 0;

  static int defaultPin = 9876;
  static String machineIp = "64.227.39.54";//'134.209.28.214';
  static int machinePort = 1883;

  static int mqttConnection = 0;


//  static String profileImagePath="https://unattendant.kleopos.com/beer/image/";
  static final profileImagePath="https://unattendant.kleopos.com/beer/image/".obs;


  static const appliedFontRegular = TextStyle(
    fontFamily: 'Karla',
    fontWeight: FontWeight.w400,
  );

  static const appliedFontMedium = TextStyle(
    fontFamily: 'Karla',
    fontWeight: FontWeight.w500,
  );

  static const appliedFontSemiBold = TextStyle(
    fontFamily: 'Karla',
    fontWeight: FontWeight.w600,
  );

  static const appliedFontBold = TextStyle(
    fontFamily: 'Karla',
    fontWeight: FontWeight.w700,
  );


  /// Permission Flags ////
  static int permissionCamera = 0;
  static int permissionGallery = 0;
  static int permissionWriteInInternalMemory = 1;
  static int permissionMicrophone = 0;
  static int permissionLocationWhileUseApp = 0;
  static int permissionLocationInBackground = 1;
  static int permissionPushNotification = 0;

  /// Permission End   ////

  static bool encryptionEnabled = false;

  static String tempEncKey = "1f3b8c7e9a91b57c5a4176b43d14c5f2aaff8b3125b876f541f3028c9a6b37e9";
  static String tempEncIV = "eabc721dbc758ec54f1c9bbf8a041b0f";
  static String commonWebSocketShuffleKey = "d8f7c3a54e2b4c8ebf5f9a1b3c4d5e6f";



  static Color themeColor = const Color.fromRGBO(71, 68, 49, 1.0);
  static Map<String, dynamic> myKeychainData = <String, dynamic>{};
  static late SharedPreferences sharedPreferences;


}