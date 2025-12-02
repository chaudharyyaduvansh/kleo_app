import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import '../managers/api_manager.dart';
import '../managers/database_manager.dart';
import '../managers/localization_manager.dart';
import '../managers/hardware_manager.dart';
import '../managers/network_manager.dart';
import '../managers/notification_manager.dart';
import '../managers/permission_manager.dart';
import '../managers/socket_manager.dart';
import '../theme/themecontroller.dart';
import 'appsession.dart';




class AppEngine implements  InterfaceNotificationReceiver
{
  late ApiManager apiManager;
  final localizationController = Get.put(LocalizationController());
  final themeController = Get.put(ThemeController());
  InterfaceNotificationReceiver interfaceNotificationReceiver = InterfaceNotificationReceiver();

  late NetworkManager networkManager;
  late NotificationManager notificationManager;
  late MqttServerClient clientMqtt;
  late String connectedMachineID = "";
  final statusLogs = [].obs;

  late Timer timerForTracking;
  late HardwareManager hardwareManager;
  //late CameraController cameraController;
 // late CameraDescription cameraDescription;
  late PermissionManager permissionManager;

  String startDate = "";
  late Timer videoSendToServerTimer;
  String trackingVideoAttachmentName = "";
  String trackingVideoAttachmentPath = "";

  late Timer backgroundTimer;
  final backgroundAudioPlayer = AudioPlayer();

  AppEngine() {
    apiManager = ApiManager();
    apiManager.init();
    networkManager = NetworkManager();
    hardwareManager = HardwareManager();
    notificationManager = NotificationManager();
    notificationManager.interfaceNotificationReceiver = this;

    permissionManager = PermissionManager();

  }

  Future<void> connectToBroker(String machineId) async
  {
     connectedMachineID = machineId;
     if (AppSession.mqttConnection==0)
     {
       AppSession.mqttConnection=1;
       clientMqtt = MqttServerClient(AppSession.machineIp, 'flutter_client');
        if (kDebugMode) {
          print('✅ Client is connected');
        }
        String machine = machineId;

        clientMqtt.port = AppSession.machinePort;
        clientMqtt.keepAlivePeriod = 20;
        clientMqtt.onConnected = onConnected;
        clientMqtt.onDisconnected = onDisconnected;
        clientMqtt.onSubscribed = ((String topic)
        {
          if (kDebugMode)
          {
            print('✅ Subscribed to $topic');
          }
        });

        clientMqtt.logging(on: false);
        clientMqtt.autoReconnect = true;
        clientMqtt.secure = false;

        try
        {
          await clientMqtt.connect('unattendant','12345@unattendant.server');
          AppSession.mqttConnection=1;
        }
        catch (e)
        {
          if (kDebugMode) {
            print('❌ Connection failed: $e');
            AppSession.mqttConnection=0;
          }
          clientMqtt.disconnect();
          return;
        }

        clientMqtt.subscribe('beer/$machine/get_status', MqttQos.atLeastOnce);
        clientMqtt.subscribe('beer/$machine/volume_dispensed', MqttQos.atLeastOnce);
        clientMqtt.subscribe('beer/$machine/pour_completed', MqttQos.atLeastOnce);
        clientMqtt.subscribe('beer/$machine/error', MqttQos.atLeastOnce);
        clientMqtt.subscribe('beer/$machine/heartbeat', MqttQos.atLeastOnce);
        clientMqtt.subscribe('beer/$machine/pour_started', MqttQos.atLeastOnce);

        clientMqtt.updates!.listen((List<MqttReceivedMessage<MqttMessage?>> messages)
        {
          final recMsg = messages[0].payload as MqttPublishMessage;
          final topic = messages[0].topic;
          final payload = MqttPublishPayload.bytesToStringAsString(recMsg.payload.message);


          if (kDebugMode) {
            print('📩 Received on $topic: $payload');
          }

          if (topic == 'beer/$machine/get_status') {
            final status = jsonEncode({"L": "Ready", "R": "Ready"});
            publish(clientMqtt, 'beer/$machine/send_status', status);
          }
          else if (topic == 'beer/$machine/error') {
            final data = jsonDecode(payload);
            if (kDebugMode) {
              print(data);
            }
          }
          else if(topic == 'beer/$machine/heartbeat'){
            final data = jsonDecode(payload);
            if (kDebugMode) {
              print(data);
            }
          }
          else if(topic == 'beer/$machine/volume_dispensed'){
            final data = jsonDecode(payload);
            if (kDebugMode) {
              print(data);
            }
          }
          else if(topic == 'beer/$machine/pour_completed'){
            final data = jsonDecode(payload);
            if (kDebugMode) {
              print(data);
            }
          }
          else if(topic == 'beer/$machine/pour_started'){
            final data = jsonDecode(payload);
            if (kDebugMode) {
              print(data);
            }
          }


        });
      }

  }

  void publishStartPour(String plu)
  {
    if (clientMqtt.connectionStatus!.state == MqttConnectionState.connected)
    {
      final topic = 'beer/$connectedMachineID/start_pour';
      final payload = jsonEncode({"plu": plu});

      final builder = MqttClientPayloadBuilder();
      builder.addString(payload);

      clientMqtt.publishMessage(topic, MqttQos.atLeastOnce, builder.payload!);
      if (kDebugMode) {
        print('📤 Sent start pour for PLU: $plu');
      }
    } else {
      if (kDebugMode) {
        print('🚫 Not connected to MQTT broker.');
      }
    }
  }


  void publish(MqttServerClient client, String topic, String message)
  {
    final builder = MqttClientPayloadBuilder();
    builder.addString(message);
    client.publishMessage(topic, MqttQos.atLeastOnce, builder.payload!);
  }

  void onConnected() {
    if (kDebugMode) {
      print('✅ Machine connected to MQTT broker');
    }
  }

  void onDisconnected() {
    if (kDebugMode) {
      print('❌ Disconnected from broker');
    }
  }

  /// Communication with web socket ///

  jumpFromNotificationToChatPage(Map<String,dynamic> notificationDic, /*ChatController*/ chatScreenController)
  {
   /* chatScreenController.chatDetailDic = notificationDic;
    if(notificationDic['chat_type']==2){
      chatScreenController.chatDetailDic['group_name'] = notificationDic['title'];
      chatScreenController.chatDetailDic['token']= notificationDic['token'];
      chatScreenController.chatDetailDic['is_group']= notificationDic['msg_type'];
      chatScreenController.chatDetailDic['chat_token']=notificationDic['token2'];
      chatScreenController.isGroup = 1;
    }
    else{
      chatScreenController.chatDetailDic['display_name'] = notificationDic['title'];
      chatScreenController.chatDetailDic['token']= notificationDic['token'];
      chatScreenController.chatDetailDic['chat_token']=notificationDic['token2'];
      chatScreenController.isGroup = 0;
    }
    Get.to(ChatScreen());*/
  }

  jumpFromNotificationToNotification(Map<String, dynamic> notificationDic){

  }

  jumpFromNotificationToAnnouncement(Map<String, dynamic> notificationDic){

  }

  jumpFromNotificationToPushToTalk(Map<String, dynamic> notificationDic){

  }

  @override
  void handleNotificationReceivedWhenAppInForeground(Map<String, dynamic> notificationResponse)
  {
    int type = int.parse(notificationResponse['type'].toString());

  }

  @override
  void handleNotificationReceivedWhenAppInBackground(Map<String, dynamic> notificationResponse)
  {
    int type = int.parse(notificationResponse['type'].toString());

  }

  @override
  void responseFromWebSocketTracker(responseData) {
    // TODO: implement responseFromWebSocketTracker
  }

  @override
  void responseFromWebSocket(responseData)
  {
    // TODO: implement responseFromWebSocket
  }

/// Handle Push Notification End ///



}


/*
Steps For Running VIPER Architecture with the Project
1. Create one static AppEngin object in MyApp
    static AppEngine appEngine = AppEngine();

2. Import Dependencies based on your requirements
    get: any # This is very important for state management and other dependency injection
    shared_preferences: ^2.2.3
    path_provider: ^2.1.3 # This is for save and read data from internal memory,
    device_info_plus: ^9.0.3 # get device information
    flutter_secure_storage: ^8.0.0 # For save device ID in Keychain
    flutter_svg: ^1.0.0 # get display svg images
    intl: ^0.19.0 # for device date time
    web_socket_channel: ^2.4.0 # IF you need webSocket other wise no need
    focus_detector_v2: ^3.1.0+1 # from this user can manage screen life cycle based on phone os
    resize: ^1.0.0 # to make response Screen design.

3. Wrap GetMaterialApp in place of MaterialApp in My app Build function
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'app_name'.tr,
      locale: localizationController.locale,
      translations: Messages(languages: languages),
      fallbackLocale: const Locale("en","US"),
      enableLog: false,
      logWriterCallback: localLogWriter,
      theme: themeController.darkTheme ? dark: light,
      home: AppSession.userId.isNotEmpty?HomeView():const OnBoardingScreen(),
    );

4. Localization Manager (for handle multiple language in project)
   1) Declare   Map<String, Map<String, String>> languages = await initLanguage(); in main function
      Change RunApp() arguments like that:  runApp( MyApp(languages: languages,));
   2) Create On Language dictionary in MyApp like
      final Map<String, Map<String, String>> languages;
   3) TranslateMessages(languages: languages), enter in GetMaterialApp-> translations:
   4) Create On LanguageController Object in AppEngin like
      final localizationController = Get.put(LocalizationController());
   5) Add language folder in assets and add file like ar.json, en.json, hi.json
   6) Add this folder entry in pub.yaml in assets like
          - assets/language/
   7) Add all json file entry in LocalizationController class in languagesArray like that
      LanguageModel(imageUrl: "xx", languageName: 'English', countryCode: 'US', languageCode: 'en'),

5. Theme Manager

6. API_Manager (This we are using for send and received data from server by using apis.)
  1) Add Base Url based on project inn Api_Manager class like
      static const String BASE_URL_TEST = 'http://';
  2) Declare api manger class object in App Engin and you can start using in all controllers.
      apiManager = ApiManager();, apiManager.init();= it will be in constructor of AppEngin
  3) Add http:any dependency in pub.yaml and do pub get

7. Network Manager (This manager will help to find application internet connection or not.)
  1) Declare network manager in appEngin
  2) Now on where you want to observer network connectivity in there you need to use network Interface.

* */