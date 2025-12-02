import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resize/resize.dart';


import '../../main.dart';
import '../theme/light_theme.dart';
enum DialogAction {yes,cancel}
class DialogsBox{
  /*static Future<DialogAction> yesNoDialog(
      BuildContext context,
      String title,
      String alertMessage,
      String iconName,
      String cancel,
      String confirm
      ) async{
    final action = await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context){
        return Material(
          type: MaterialType.transparency,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
              //  margin: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: MyApp.appEngine.themeController.getCurrentTheme().scaffoldBackgroundColor,
                  border: Border.all(color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,)
                  // gradient: boxGradient,
                ),
             //   padding:  EdgeInsets.symmetric(vertical: 5),
                height: min(45.vh, 800),
                width: min(100.vw, 500),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 6.vh,width: 100.vw,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: (){
                            Navigator.pop(context);
                          },
                          child: Padding(
                            padding: const EdgeInsetsDirectional.only(end: 5),
                            child: Container(
                                height: 5.vh,
                                width: 5.vh,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: AppColors.redColor,
                                  // gradient: boxGradient,
                                ),
                                child: Icon(Icons.close,color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,)
                            ),
                          ),
                        ),
                      ],
                    ),
                    ),
                    SizedBox(height: 1.vh,),
                    Container(
                   //   margin: EdgeInsets.symmetric(horizontal: 10.vw),
                      height: 12.vh,
                      width: 100.vw,
                      child: Image.asset(AssetsImage.alertIconPath+iconName),
                    ),
                    SizedBox(height: 1.vh,),
                    SizedBox(
                        width: 100.vw,
                        child: Center(child: Text(title,style: TextStyle(fontSize: min(16.sp, 24),decoration: TextDecoration.none, color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,fontWeight: FontWeight.bold)))),
                    SizedBox(height: 2.vh),
                    Container(
                      margin: EdgeInsets.only(left: 2.vw,right: 2.vw),
                      width: 100.vw,
                      child:  Center(child: Text(alertMessage,style: TextStyle(fontSize: min(15.sp, 24),decoration: TextDecoration.none, color: AppColors.greyColor,),textAlign: TextAlign.center,)),
                    ),
                    SizedBox(height: 3.vh),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            Navigator.of(context).pop(DialogAction.cancel);
                            },
                          child: Container(
                            height:5.vh,
                            width: min(30.vw, 200),
                            decoration: BoxDecoration(
                                color: MyApp.appEngine.themeController.getCurrentTheme().shadowColor,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow:  [BoxShadow(
                                    color: MyApp.appEngine.themeController.getCurrentTheme().focusColor.withOpacity(0.7),
                                    blurRadius: 5.0
                                )]
                            ),
                                        child: Center(child: Text(cancel,style: TextStyle(fontSize: min(12.sp, 21),color: AppColors.redColor,),)),
                          ),
                        ),
                        GestureDetector(
                          onTap: () async
                          {
                            Navigator.of(context).pop(DialogAction.yes);
                            },
                          child: Container(
                            height:5.vh,
                            width: min(30.vw, 200),
                            decoration: BoxDecoration(
                                           color: MyApp.appEngine.themeController.getCurrentTheme().indicatorColor,
                                           borderRadius: BorderRadius.circular(10),
                                           boxShadow:  [BoxShadow(
                                           color: MyApp.appEngine.themeController.getCurrentTheme().focusColor,
                                           blurRadius: 5.0
                                           )]

                                ),
                                       child: Center(child: Text(confirm,style: TextStyle(fontSize: min(12.sp, 21),color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,decoration: TextDecoration.none),)),
                                     ),
                                   ),
                                  ],
                                ),

                  ],
                ),
              ),
            ],
          ),
        );
        },

    );
    return (action != null) ? action : DialogAction.cancel;
  }
*/
}