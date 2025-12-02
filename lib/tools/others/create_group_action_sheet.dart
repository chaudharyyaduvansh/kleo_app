import 'dart:math';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:resize/resize.dart';

import '../../main.dart';
import '../engine/appprofile.dart';
import '../engine/appsession.dart';
import '../theme/light_theme.dart';
class CreateGroupActionSheet {
  // Static method to display the action sheet
  static void show({
    required List<CreateGroupActionSheetItem> items,
    String? memberName, String? departmentName,String? designation,String? profileImg,
  }) {
    Get.bottomSheet(
      isScrollControlled: true,  // Ensures content doesn't overflow
      backgroundColor: Colors.transparent,  // Optional transparent background
      Container(
        padding: EdgeInsets.only(left: 2.vw,right: 2.vw),
        alignment: Alignment.bottomCenter,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
             width:AppProfile.isWebOrDesktop?100.vw: 100.vw,
              height:AppProfile.isWebOrDesktop?10.vh:10.vh,
              decoration: BoxDecoration(
                  color: MyApp.appEngine.themeController.getCurrentTheme().primaryColorDark,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),topRight: Radius.circular(10)),
                border: Border.all(
                  color: AppColors.greyColor, // Change this to your desired border color
                  width: 1, // Adjust border width
                ),
              ),
              child: Padding(
                padding:  EdgeInsets.only(top: 1.vh),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: min(2.vw, 15)),
                      child: Container(
                        // This determines the thickness of the outer circle
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.greyColor, // Color of the outer circle
                            width: 0.5.vw, // Thickness of the outer circle
                          ),
                        ),
                        child: CircleAvatar(
                            radius: 25,
                            backgroundColor: MyApp.appEngine.themeController.getCurrentTheme().scaffoldBackgroundColor,
                            child: ClipOval(
                              ////
                             child: Image.network(
                                (profileImg!="") as String,
                                fit: BoxFit.cover,
                                width: 50,
                                height: 50,
                              )
                            )),
                      ),
                    ),
                     Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         if (memberName != null)
                         Text(
                           memberName,
                           style: TextStyle(fontSize: 18,color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,),
                         ),
                         if (designation != null)
                           Row(
                             children: [
                                Text(
                                 "Designation:  ",
                                 style: TextStyle(color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,),
                               ),
                               Text(
                                 designation,
                                 style: TextStyle(
                                     fontSize: min(10.sp, 18),
                                     fontWeight: FontWeight.bold,
                                     color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor),
                               ),
                             ],
                           ),
                         if (departmentName != null)
                           Row(
                             children: [
                               Text(
                                 "Department: ",
                                 style: TextStyle(
                                     fontSize: min(10.sp, 16),
                                     color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,),
                               ),
                               Text(
                                 departmentName,
                                 style: TextStyle(
                                     fontSize: min(10.sp, 16),
                                     color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,
                                     fontWeight: FontWeight.bold),
                               ),
                             ],
                           ),
                       ],
                     ),
                    Spacer(),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 1.vw),
                      width: 4.vh,
                      height: 4.vh,
                      decoration: BoxDecoration(
                        color: AppColors.redColor,
                        borderRadius: const BorderRadius.all(Radius.circular(25))
                      ),
                      child: GestureDetector(
                        onTap: (){
                          Get.back();
                        },
                        child: Center(
                        child: Text("X",style: TextStyle(color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,fontSize: min(14.sp, 18),fontWeight: FontWeight.bold),),),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: 100.vw,
              // height: 18.vh,
              alignment: Alignment.center,
              padding: EdgeInsets.all(12),
              decoration:  BoxDecoration(
                color: AppColors.greyColor,
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal, // Horizontal scrolling
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: items.map((item)
                  {
                    return GestureDetector(
                      onTap: () {
                        item.onTap();
                        Get.back(); // Close the sheet
                      },
                      child: Container(
                        margin: EdgeInsets.only(left: 1.vw,right: 1.vw),
                        width: min(26.vw, 130),
                        decoration: BoxDecoration(
                          color:  MyApp.appEngine.themeController.getCurrentTheme().scaffoldBackgroundColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Icon(item.icon, size: 28, color: item.iconName=="Delete"?AppColors.redColor: MyApp.appEngine.themeController.getCurrentTheme().indicatorColor),
                            ),
                            SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsets.all(0.0),
                              child: Text(textAlign: TextAlign.center,
                                item.iconName,
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500,color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,),
                              ),
                            ),
                            SizedBox(height: 8),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            Container(
              height: 10.vh,
              width: 100.vw,
              decoration: BoxDecoration(
                  color: MyApp.appEngine.themeController.getCurrentTheme().scaffoldBackgroundColor,
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(0),bottomRight: Radius.circular(0))
              ),
            ),
          ],
        ),
      ),

    );
  }
}

// Class to represent an action sheet item
class CreateGroupActionSheetItem {
  final String iconName;
  final IconData icon;
  final VoidCallback onTap;

  CreateGroupActionSheetItem({
    required this.iconName,
    required this.icon,
    required this.onTap,
  });
}
