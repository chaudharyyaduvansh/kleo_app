
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:kleo/tools/managers/progress_manager.dart';

import '../../main.dart';
import '../engine/appprofile.dart';
import '../engine/appsession.dart';
import '../others/others.dart';


class ApiManager extends GetConnect
{
 // static String BASE_URL_TEST = "http://139.59.44.69:3030/admin/";//'http://24.199.68.218/api/v1';//'http://192.168.100.57:8081/api/'; //lcoal url
  static String BASE_URL_TEST = "https://unattendant.kleopos.com/";//'http://24.199.68.218/api/v1';//'http://192.168.100.57:8081/api/'; //lcoal url
  static String BASE_URL_STAGE = 'https://'; //stage url
  static String BASE_URL_LIVE = 'https://'; //Live url

  static String VOIP_BASE_URL_LIVE = 'https://${AppSession.appDomain}:5012/api/'; //Live url

  static String BASE_URL_APPLY =  BASE_URL_TEST;
  late final GetConnect getConnect = Get.find < GetConnect > ();

  void init() async {
    Get.put <GetConnect> (GetConnect()); //initializing GetConnect
  }

  Future < dynamic > apiByGet(String apiURL, String apiName) async
  {
    apiURL = "$BASE_URL_APPLY$apiURL";

    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
    }

    final headers = {
      "accept":  "*/*",
    };

    Response response = await getConnect.get(apiURL,headers: headers);

    if (kDebugMode) {
      print("Response API_NAME: $apiName");
      print("Response Data: ${response.body}");
    }
    if (response.statusCode == 200)
    {
      return response.body;
    }
    else
    {
      return <String,dynamic>{};
    }
  }

  Future<dynamic> apiByPostByForm(Map<String,dynamic> data, String apiURL, String apiName)
  async {
    apiURL = "$BASE_URL_APPLY$apiURL";

    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request API_DATA: $data");
    }

    FormData formData = FormData(data);
    Response response = await getConnect.post(apiURL, formData);

    if (kDebugMode) {
      print("Response API_NAME: $apiName");
      print("Response Status Code: ${response.statusCode} Status: ${response.statusText}");
      print("Response Data: ${response.body}");
    }
    if (response.statusCode == 200) {
      return response.body;
    } else {
      return <String,dynamic>{};
    }
  }

  Future<dynamic> apiByMultipart(Map<String,dynamic> data, String apiURL, String apiName, String filepath, String filename, String fileType,String filenameApi) async
  {
    data['api']=apiName;
    data['date_time']=DateTime.now().toString();
    apiURL = "$BASE_URL_APPLY$apiURL";

    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request API_DATA: $data");
    }

    final headers = {
      "device_id":  AppSession.myDeviceUniqueId,
    };

    if(filepath.isNotEmpty){
      final fileData = await File(filepath).readAsBytes();
      data[filenameApi] = MultipartFile(fileData, filename: filename);
    }

    FormData formData = FormData(data);
    Response response = await getConnect.post(apiURL, formData,headers: headers);
    if (kDebugMode) {
      print("Response API_NAME: $apiName");
      print("Response API_URL: ${response.body}");
    }
    if (response.statusCode == 200)
    {
      return response.body;
    }
    else {
      ProgressManager.snackBarMessage("Alert", "Something went wrong, Please try again.");
      return <String,dynamic>{};
    }
  }
  Future<dynamic> apiPostByDynamic(dynamic data, String apiURL, String apiName, bool isJson, String eneKey, String encIV) async {
    apiURL = "$BASE_URL_APPLY$apiURL";
    //"content-type": "application/x-protobuf",
    String requestJsonString = "";
    final headers = {
      "Accept": "application/json",
      'Authorization': 'Bearer ${AppSession.myJWBearerToken}',
      'Device-Id': AppSession.myDeviceUniqueId,
      "content-type": "application/json"
    };
    Map<String,dynamic> finalDic = <String,dynamic>{};
    finalDic['data'] = data;
    finalDic['date_time'] = othersGetCurrentDateWithAllComponent('yyyy-MM-dd HH:mm:ss');
    finalDic['api'] = apiName;
    if(isJson==true){
      requestJsonString = othersMapToJson(finalDic);
    }
    if (kDebugMode) {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request API_DATA: $finalDic");
    }

    if(AppSession.encryptionEnabled==true)
    {
      String encData = othersEncryptionAESForString(requestJsonString, 1,eneKey, encIV);
      Map<String,dynamic> finalJson = <String,dynamic>{};
      finalJson['data'] = encData;
      requestJsonString = othersMapToJson(finalJson);
    }

    Response response = await getConnect.post(apiURL, requestJsonString, headers: headers,contentType: "application/json");
    if (kDebugMode)
    {
      print("Response API_NAME: $apiName");
      print("Response Status Code: ${response.statusCode} Status: ${response.statusText}");
    }

    if (response.statusCode == 200) {
      String responseString =  response.bodyString.toString();
      if(AppSession.encryptionEnabled==true)
      {
        String decData = othersDecryptionAESForString(responseString, 1,eneKey, encIV);
        responseString = decData;
        if(decData.length<=10){
          Map<String,dynamic> noDataFoundResponse = <String,dynamic>{};
          noDataFoundResponse['message'] = response.statusText;
          noDataFoundResponse['status'] = 2000;
          logoutBecauseOfApiDecryptionFailed(); // failed data encryption
          return noDataFoundResponse;
        }
      }
      if (kDebugMode) {
        print("decData --- $responseString");
      }
      return json.decode(responseString);
    }
    else {
      Map<String,dynamic> errorResponse = <String,dynamic>{};
      errorResponse['message'] = response.statusText;
      errorResponse['status'] = 201;
      return errorResponse;
    }
  }


  Future<dynamic> apiByMultipartByGetx(Map<String,dynamic> data, String apiURL, String apiName, String filepath, String filename, String fileType)
  async
  {
    apiURL = "$BASE_URL_APPLY$apiURL";

    if(filepath.isNotEmpty) {
      final fileData = await File(filepath).readAsBytes();
      data['file'] = MultipartFile(fileData, filename: filename);
    }
    FormData formData = FormData(data);
    Response response = await getConnect.post(apiURL, formData);
    if (kDebugMode) {
      print("Response API_NAME: $apiName");
      print("Response Status Code: ${response.statusCode} Status: ${response.statusText}");
      print("Response Data: ${response.body}");
    }
    if (response.statusCode == 200) {
      return response.body;
    }
    else {
      return <String,dynamic>{};
    }
  }

  Future<dynamic> apiByMultipartWithHeader(Map<String,dynamic> data, String apiURL, String apiName, String filepath, String filename, bool isJson, String eneKey, String encIV) async
  {
    apiURL = "$BASE_URL_APPLY$apiURL";
    String requestJsonString = "";
    var request = http.MultipartRequest(
        "POST", Uri.parse(apiURL));

    final fileData = await File(filepath).readAsBytes();
    request.headers["Accept"] = "application/json";
    request.headers["Authorization"] = 'Bearer ${AppSession.myJWBearerToken}';
    request.headers["Device-Id"] = AppSession.myDeviceUniqueId;
    request.headers["content-type"] = "application/json";

    data['datetime'] = othersGetCurrentDateWithAllComponent('yyyy-MM-dd HH:mm:ss');
    data['api_name'] = apiName;

    if(isJson==true){
      requestJsonString = othersMapToJson(data);
    }

    if (kDebugMode)
    {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $apiURL");
      print("Request API_DATA: $requestJsonString");
    }
    Map<String,dynamic> finalData = <String,dynamic>{};
    if(AppSession.encryptionEnabled==true)
    {
    //  String encData = othersEncryptionAESForString(requestJsonString, 1,eneKey, encIV);
     // finalData['data'] = encData;
    }
    else{
      finalData['data'] = data;
    }

    for (dynamic key in finalData.keys)
    {
      request.fields[key] = finalData[key].toString();
    }
    if(filepath.isEmpty)
    {
      request.files.add(http.MultipartFile.fromBytes(filename, fileData));
    }
    else {
      request.files.add(await http.MultipartFile.fromPath(filename, filepath));
    }
    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (kDebugMode) {
      print("Response API_NAME: $apiName");
      print("Response API_URL: ${response.body}");
    }
    if (response.statusCode == 200)
    {
      String responseString =  response.body.toString();
      if(AppSession.encryptionEnabled==true)
      {
       /* String decData = othersDecryptionAESForString(responseString, 1,eneKey, encIV);
        responseString = decData;
        if(decData.length<=10){
          Map<String,dynamic> noDataFoundResponse = <String,dynamic>{};
          noDataFoundResponse['message'] = response.statusCode;
          noDataFoundResponse['status'] = 2000;
          logoutBecauseOfApiDecryptionFailed(); // failed data encryption
          return noDataFoundResponse;
        }*/
      }
      if (kDebugMode) {
        print("decData --- $responseString");
      }
      return json.decode(responseString);
    }
    else {
      Map<String,dynamic> errorResponse = <String,dynamic>{};
      errorResponse['message'] = response.statusCode;
      errorResponse['status'] = 201;
      return errorResponse;
    }
  }

  // for this you need to import http dependency
  apiHandleHTTPClientByPost(dynamic data, String url, String apiName, String sendTo )
  async
  {
    url = "$BASE_URL_APPLY$url";

    if (kDebugMode)
    {
      print("Request API_NAME: $apiName");
      print("Request API_URL: $url");
      print("Request API_DATA: $data");
    }

    //"content-type": "application/x-protobuf",
    final headers = {
      "Accept": "application/json",
      'Authorization': 'Bearer ${AppSession.myJWBearerToken}',
      'Device-Id': AppSession.myDeviceUniqueId,
      "content-type": "application/json"
    };
    //var mBody = jsonEncode(data);
    final response = await http.post(Uri.parse(url), headers:
    headers, body:data);

    if (kDebugMode)
    {
      print("Response API_NAME: $apiName");
      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");
    }
    if (response.statusCode == 200)
    {
      final String responseBody = response.body;
      if (kDebugMode) {
        print(response.body);
      }
    }
    else
    {
      // response error handler
    }
  }

  static logoutBecauseOfApiDecryptionFailed()
  {
  /*  AppSession.userToken = "";
    AppSession.myEmail = "";
    AppSession.myMobileNumber = "";
    AppSession.myDisplayName = "";
    AppSession.isActiveUser = "";
    AppSession.isActiveUserLabel = "";
    AppSession.tempEncKey = "";
    AppSession.tempEncKey = "";
    AppSession.tempEncIV = "";
    AppSession.myJWBearerToken = "";
    AppSession.profilePic = "";
    AppSession.myDepartmentName = "";
    AppSession.myDesignationName = "";
    AppProfile.saveDataInInternalMemory();
    Get.offAll(LoginView());

    // close Tracking from this device:
    MyApp.appEngine.stopTracking();*/
  }
}
