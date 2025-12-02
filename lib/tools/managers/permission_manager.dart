

import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

import '../engine/appsession.dart';

class PermissionManager
{

  PermissionManager();

  Future<void> checkCameraPermission() async
  {
    var status = await Permission.camera.status;
    AppSession.permissionCamera = 0;
    if (status.isGranted)
    {
      if (kDebugMode)
      {
        print("Camera permission granted");
      }
      AppSession.permissionCamera = 1;
    }
    else if (status.isDenied)
    {
      if (kDebugMode) {
        print("Camera permission denied");
      }
      // Optionally, request it
      PermissionStatus newStatus = await Permission.camera.request();
      if (newStatus.isGranted) {
        if (kDebugMode) {
          print("Camera permission granted after request");
        }
      } else {
        if (kDebugMode) {
          print("Camera permission still denied");
        }
        AppSession.permissionCamera = 1;
      }
    } else if (status.isPermanentlyDenied) {
      if (kDebugMode) {
        print("Camera permission permanently denied. Open settings.");
      }
      openAppSettings(); // optional: open app settings for manual enable
    }
  }

  Future<void> checkGalleryPermission() async {
    Permission permission;
    AppSession.permissionGallery = 0;
    if (Platform.isIOS)
    {
      permission = Permission.photos;
    }
    else if (Platform.isAndroid) {
      if (await Permission.photos.isGranted || await Permission.storage.isGranted)
      {
        if (kDebugMode) {
          print("Gallery permission granted");
        }
        AppSession.permissionGallery = 1;
        return;
      }
      // Android 13+ may use photos permission
      if (await Permission.photos.request().isGranted)
      {
        if (kDebugMode) {
          print("Gallery permission granted on Android 13+");
        }
        return;
      }
      // Fallback to storage permission
      permission = Permission.storage;
    } else {
      if (kDebugMode) {
        print("Unsupported platform");
      }
      return;
    }

    var status = await permission.status;

    if (status.isGranted) {
      if (kDebugMode) {
        print("Gallery permission granted");
      }
      AppSession.permissionGallery = 1;

    } else if (status.isDenied) {
      var newStatus = await permission.request();
      if (newStatus.isGranted) {
        if (kDebugMode) {
          print("Gallery permission granted after request");
        }
        AppSession.permissionGallery = 1;

      } else {
        if (kDebugMode) {
          print("Gallery permission still denied");
        }
      }
    } else if (status.isPermanentlyDenied) {
      if (kDebugMode) {
        print("Gallery permission permanently denied. Open settings.");
      }
      openAppSettings();
    }
  }

  Future<void> checkMicrophonePermission() async {
    var status = await Permission.microphone.status;
    AppSession.permissionMicrophone = 0;

    if (status.isGranted) {
      if (kDebugMode) {
        print("Microphone permission granted");
      }
      AppSession.permissionMicrophone = 1;

    } else if (status.isDenied) {
      var newStatus = await Permission.microphone.request();
      if (newStatus.isGranted) {
        if (kDebugMode) {
          print("Microphone permission granted after request");
        }
        AppSession.permissionMicrophone = 1;
      } else {
        if (kDebugMode) {
          print("Microphone permission still denied");
        }
      }
    } else if (status.isPermanentlyDenied) {
      if (kDebugMode) {
        print("Microphone permission permanently denied. Please enable it in settings.");
      }
      openAppSettings(); // Optional: direct the user to system settings
    }
  }

  Future<void> checkLocationPermission() async
  {
    AppSession.permissionLocationWhileUseApp = 0;

    var status = await Permission.location.status;

    if (status.isGranted) {
      if (kDebugMode) {
        print("Location permission granted");
      }
      AppSession.permissionLocationWhileUseApp = 1;

    } else if (status.isDenied) {
      var newStatus = await Permission.location.request();
      if (newStatus.isGranted) {
        if (kDebugMode) {
          print("Location permission granted after request");
        }
        AppSession.permissionLocationWhileUseApp = 1;

      } else {
        if (kDebugMode) {
          print("Location permission still denied");
        }
      }
    } else if (status.isPermanentlyDenied) {
      if (kDebugMode) {
        print("Location permission permanently denied. Open settings.");
      }
      openAppSettings(); // Optional: opens settings for manual change
    }
  }

  Future<void> requestPushNotificationPermission() async
  {
    AppSession.permissionPushNotification=0;
    if (Platform.isIOS) {
      var status = await Permission.notification.status;
      if (status.isGranted) {
        if (kDebugMode) {
          print("iOS: Notification permission already granted.");
        }
        AppSession.permissionPushNotification=1;

      } else {
        var newStatus = await Permission.notification.request();
        if (newStatus.isGranted) {
          if (kDebugMode) {
            print("iOS: Notification permission granted after request.");
          }
          AppSession.permissionPushNotification=1;

        } else {
          if (kDebugMode) {
            print("iOS: Notification permission denied.");
          }
        }
      }
    } else if (Platform.isAndroid) {
      // Only for Android 13+ (API 33+)
      var androidVersion = await _getAndroidSdkInt();
      if (androidVersion >= 33) {
        var status = await Permission.notification.status;
        if (status.isGranted) {
          if (kDebugMode) {
            print("Android 13+: Notification permission already granted.");
          }
          AppSession.permissionPushNotification=1;

        } else {
          var newStatus = await Permission.notification.request();
          if (newStatus.isGranted) {
            if (kDebugMode) {
              print("Android 13+: Notification permission granted after request.");
            }
            AppSession.permissionPushNotification=1;

          } else {
            if (kDebugMode) {
              print("Android 13+: Notification permission denied.");
            }
          }
        }
      } else {
        if (kDebugMode) {
          print("Android <13: Notification permission not required.");
        }
      }
    }
  }

// Helper for Android SDK version
  Future<int> _getAndroidSdkInt() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    final androidInfo = await deviceInfoPlugin.androidInfo;
    return androidInfo.version.sdkInt;
  }


}