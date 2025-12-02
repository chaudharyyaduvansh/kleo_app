import 'dart:math';

import 'package:animated_shimmer/animated_shimmer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:resize/resize.dart';
import '../../main.dart';

import '../engine/appprofile.dart';
import '../engine/appsession.dart';
import '../managers/localization_manager.dart';
import '../theme/light_theme.dart';






Widget customTextFormField(TextEditingController textController, Icon prefixIcon ,Icon suffixIcon, double borderRadius, String hintText, String labelText, bool textEnabled, FocusNode focusNode,)
{
  //FocusNode mobileNumberFocusNode = FocusNode();

  return TextFormField(
    controller: textController,
    keyboardType: TextInputType.emailAddress,
    readOnly: false,
    decoration: InputDecoration(
      filled: true,
      fillColor: const Color.fromRGBO(255, 255, 255, 1.0),
      labelText: hintText,
      suffixIcon: GestureDetector(
          child: suffixIcon),
      focusedBorder: OutlineInputBorder(
        borderRadius:BorderRadius.circular(10.0),
        borderSide: const BorderSide(
          color: Colors.grey,
          width: 1.0,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius:BorderRadius.circular(10.0),
        borderSide: const BorderSide(
          color: Colors.grey,
          width: 1.0,
        ),
      ),
      labelStyle: const TextStyle(
          color: Color(0xFF424242)
      ),
    ),
  );


  /*return TextFormField(
    controller: textController,
    enabled:textEnabled,
    focusNode: focusNode,
    style: const TextStyle(
      fontSize: 17,
      color: Colors.blue,
      fontWeight: FontWeight.w600,
    ),
    onChanged: (value) {

    },
    decoration: InputDecoration(
      focusColor: Colors.white,
      //add prefix icon
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide:
        const BorderSide(color: Colors.blue, width: 1.0),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      fillColor: Colors.grey,
      hintText: hintText,
      //make hint text
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
      //create lable
      labelText: labelText,
      //lable style
      labelStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
    ),
  );*/
}

alertDialogWithToButton(BuildContext context,String title, String description,String buttonActiveTitle, String buttonCancelTitle,Function(String buttonTitle) buttonActiveTap, Function(String buttonTitle) buttonCancelTap,)
{
  showDialog(
    context: context,
    builder: (BuildContext context)
    {
      return Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: Colors.black26,
        child: Dialog(
          elevation: 1,
          backgroundColor: const Color(0xffffffff),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 30.0,right: 30),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 25.0,right: 25),
                child: Text(
                  description,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              const Divider(
                height: 1,
              ),
              Row(children: [
                const Spacer(),
                SizedBox(
                    height: 50,
                    width: MediaQuery.of(context).size.width/2-50,
                    child:InkWell(
                      highlightColor: Colors.grey[200],
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(15.0),
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        buttonActiveTap(buttonActiveTitle);
                      },
                      child: Center(
                        child: Text(
                          buttonActiveTitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18.0,
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                ),
                const Spacer(),
                Container(height: 50,width: 1.0,color: Colors.grey[200],),
                const Spacer(),
                SizedBox(
                    height: 50,
                    width: MediaQuery.of(context).size.width/2-50,
                    child:InkWell(
                      borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(15.0),
                      ),
                      highlightColor: Colors.grey[200],
                      onTap: () {
                        Navigator.of(context).pop();
                        buttonCancelTap(buttonCancelTitle);
                      },
                      child:  Center(
                        child: Text(
                          buttonCancelTitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    )
                ),
                const Spacer(),
              ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget customAppBar(BuildContext context, String title)
{
  return SizedBox(
    height: 84,
    width: MediaQuery.of(context).size.width,
    child: Padding(
      padding: const EdgeInsets.only(top: 1),
      child: Center(
        child: Text(title,
          style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold
          ),
        ),
      ),
    ),
  );
}

Widget customAppBarBasedOnProject(BuildContext context, String title)
{
  return SizedBox(
    height: 70,
    width: MediaQuery.of(context).size.width,
    child: Padding(
      padding: const EdgeInsets.only(top: 40,left: 20),
      child: Text(title,
        style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold
        ),
      ),
    ),
  );
}

Widget customAppbarWithLeftMenuBar(GlobalKey<ScaffoldState> scaffoldKey,BuildContext context,String title){
  return Container(
    height: 12.vh,width: 100.vw,
    color: MyApp.appEngine.themeController.getCurrentTheme().primaryColorDark,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding:  EdgeInsets.only(left: 5.vw),
          child: GestureDetector(
            onTap: (){
              print("click on Setting Button");
              scaffoldKey.currentState?.openDrawer();
            },
            child: drawerButtonLeft(context),
          ),
        ),
        Text(title,style: TextStyle(fontSize: 18.sp,color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,fontWeight: FontWeight.bold),),
        Padding(
          padding:  EdgeInsets.only(left: 5.vw),
          child: SizedBox(
            height: 6.vh,width: 6.vh,
          ),
        ),
      ],
    ),
  );
}
Widget customAppbarWithRightMenuBar(GlobalKey<ScaffoldState> scaffoldKey,BuildContext context,String title){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Padding(
        padding:  EdgeInsets.only(left: 5.vw),
        child: SizedBox(
          height: 6.vh,width: 6.vh,
        ),
      ),
      Text(title,style: TextStyle(fontSize: 18.sp,color: Color(0xFF04123E),fontWeight: FontWeight.bold),),
      Padding(
        padding:  EdgeInsets.only(right: 5.vw),
        child: GestureDetector(
          onTap: (){
            print("click on Setting Button");
            scaffoldKey.currentState?.openEndDrawer();
          },
          child: drawerRightSideButtonWhiteBg(context),
        ),
      ),

    ],
  );
}

/*Widget customAppBarWithBackButton(BuildContext context, String title)
{
  return Column(
    children: [
      Container(
        height: MediaQuery.of(context).size.height * 0.12,
        width: MediaQuery.of(context).size.width,
        color: Color.fromRGBO(204, 227, 146, 1),
        padding: EdgeInsets.symmetric(horizontal: 5.vw),
        child: Column(
          children: [
            SizedBox(height: 4.vh),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.vw),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  GestureDetector(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Icon(Icons.arrow_back),
                    ),
                    onTap: (){
                      Get.back();
                    },
                  ),
                  Center(
                    child: Text(
                      title,
                      style: AppSession.appliedFontBold.copyWith(fontSize: 2.6.vh),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

    ],
  );
}*/

Widget customAppBarWithBackButton(BuildContext context, String title) {
  return Column(
    children: [
      Container(
        height: MediaQuery.of(context).size.height * 0.12,
        width: MediaQuery.of(context).size.width,
        color: Color.fromRGBO(204, 227, 146, 1),
        padding: EdgeInsets.symmetric(horizontal: 5.vw),
        child: Padding(
          padding:  EdgeInsets.only(top: 4.0.vh),
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(Icons.arrow_back,color:MyApp.appEngine.themeController.getCurrentTheme().focusColor
                    ,),
                  ),
                ),
                Center(
                  child: Text(
                    title.tr,
                    style: AppSession.appliedFontBold.copyWith(fontSize: 2.6.vh,color: MyApp.appEngine.themeController.getCurrentTheme().focusColor),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}


Widget customAppBarWithBackButtonAndRightButton(BuildContext context, String title, GestureDetector rightSideButton)
{
  return Container(
    color: MyApp.appEngine.themeController.getCurrentTheme().primaryColorDark,
    height: AppProfile.isWebOrDesktop?70:12.vh,
    width: MediaQuery.of(context).size.width,
    child: Padding(
      padding:  EdgeInsets.only(top:AppProfile.isWebOrDesktop?10:5.vh),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding:  EdgeInsets.only(left: 4.vw,right: 4.vw),
            child: GestureDetector(
              onTap: (){
                Get.back();
              },
              child: Icon(Icons.arrow_back_ios,color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,)
            ),
          ),
          Text(title,style: TextStyle(fontSize: AppProfile.isWebOrDesktop?18:14.sp,color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor),),
          rightSideButton,
        ],),
    ),
  );
}

Widget roundProfileContainer(Widget inputWidget)
{
  return Padding(
    padding: const EdgeInsets.only(left: 8.0,right: 8.0),
    child: Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: const BorderRadius.all(
                Radius.circular(25.0) //                 <--- border radius here
            )
        ),
        child: inputWidget
    ),
  );
}

languageMenuActionSheet(BuildContext buildContext, LocalizationController localizationController)
{
  showModalBottomSheet(
      context: buildContext,
      isScrollControlled: false,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) => StatefulBuilder(builder: (context, state) => Container(
        constraints: BoxConstraints(
            minHeight: 100, minWidth: double.infinity, maxHeight: MediaQuery.of(context).size.height * 0.21
        ),
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.0),
              topRight: Radius.circular(15.0),
            )
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text("Choose Language",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
            const SizedBox(height: 10),
            GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                  localizationController.setLanguage(Locale(MyApp.appEngine.localizationController.languagesArray[0].languageCode,MyApp.appEngine.localizationController.languagesArray[0].countryCode));
                },
                child: Text(
                  MyApp.appEngine.localizationController.languagesArray[0].languageName,
                  style: const TextStyle(fontSize: 17,color: Colors.black),)
            ),
            const SizedBox(height: 10),
            GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                  localizationController.setLanguage(Locale(MyApp.appEngine.localizationController.languagesArray[1].languageCode,MyApp.appEngine.localizationController.languagesArray[1].countryCode));
                },
                child: Text(
                  MyApp.appEngine.localizationController.languagesArray[1].languageName,
                  style: const TextStyle(fontSize: 17,color: Colors.black),)
            ),
          ],
        ),
      )
      )
  );
}
Widget textFormFieldNormal(TextEditingController textController, double borderRadius, String hintText, String labelText, bool textEnabled, FocusNode focusNode,)
{
  //FocusNode mobileNumberFocusNode = FocusNode();

  return TextFormField(
    controller: textController,
    keyboardType: TextInputType.emailAddress,
    readOnly: false,
    decoration: InputDecoration(
      filled: true,
      fillColor: const Color.fromRGBO(255, 255, 255, 1.0),
      labelText: hintText,
      focusedBorder: OutlineInputBorder(
        borderRadius:BorderRadius.circular(15.0),
        borderSide: const BorderSide(
          color: Color.fromRGBO(4, 18, 62, 1),
          width: 2.0,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius:BorderRadius.circular(15.0),
        borderSide: const BorderSide(
          color: Colors.grey,
          width: 1.0,
        ),
      ),
      labelStyle: const TextStyle(
          color: Color(0xFF424242)
      ),
    ),
  );


  /*return TextFormField(
    controller: textController,
    enabled:textEnabled,
    focusNode: focusNode,
    style: const TextStyle(
      fontSize: 17,
      color: Colors.blue,
      fontWeight: FontWeight.w600,
    ),
    onChanged: (value) {

    },
    decoration: InputDecoration(
      focusColor: Colors.white,
      //add prefix icon
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide:
        const BorderSide(color: Colors.blue, width: 1.0),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      fillColor: Colors.grey,
      hintText: hintText,
      //make hint text
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
      //create lable
      labelText: labelText,
      //lable style
      labelStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
    ),
  );*/
}

Widget textFormFieldPrefixIcon(TextEditingController textController, Icon prefixIcon , double borderRadius, String hintText, String labelText, bool textEnabled, FocusNode focusNode,)
{
  //FocusNode mobileNumberFocusNode = FocusNode();

  return TextFormField(
    style: TextStyle(color: MyApp.appEngine.themeController.getCurrentTheme().focusColor),
    maxLength: labelText=="emailId"?null:30,
    controller: textController,
    keyboardType: labelText=="emailId"?TextInputType.emailAddress:TextInputType.emailAddress,
    readOnly: false,
    decoration: InputDecoration(
      filled: true,
      fillColor: MyApp.appEngine.themeController.getCurrentTheme().scaffoldBackgroundColor,
      labelText: hintText,
      counterStyle: TextStyle(color:MyApp.appEngine.themeController.getCurrentTheme().focusColor),
      prefixIcon:  GestureDetector(
          child: prefixIcon),
      focusedBorder: OutlineInputBorder(
        borderRadius:BorderRadius.circular(15.0),
        borderSide:  BorderSide(
          color: MyApp.appEngine.themeController.getCurrentTheme().indicatorColor,
          width: 2.0,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius:BorderRadius.circular(15.0),
        borderSide:  BorderSide(
          color: AppColors.greyColor.withOpacity(0.8),
          width: 1.0,
        ),
      ),
      labelStyle:  TextStyle(
          color: MyApp.appEngine.themeController.getCurrentTheme().focusColor
      ),
    ),
  );


  /*return TextFormField(
    controller: textController,
    enabled:textEnabled,
    focusNode: focusNode,
    style: const TextStyle(
      fontSize: 17,
      color: Colors.blue,
      fontWeight: FontWeight.w600,
    ),
    onChanged: (value) {

    },
    decoration: InputDecoration(
      focusColor: Colors.white,
      //add prefix icon
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide:
        const BorderSide(color: Colors.blue, width: 1.0),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      fillColor: Colors.grey,
      hintText: hintText,
      //make hint text
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
      //create lable
      labelText: labelText,
      //lable style
      labelStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
    ),
  );*/
}

/*Widget textFormFieldPrefixIconAndSufficIcon(BuildContext context,TextEditingController textController, Icon prefixIcon , Icon suffixIcon , double borderRadius, String hintText, String labelText, bool textEnabled, FocusNode focusNode,)
{
  //FocusNode mobileNumberFocusNode = FocusNode();

  return TextFormField(
    style: TextStyle(color: MyApp.appEngine.themeController.getCurrentTheme().focusColor),
    controller: textController,
    obscureText: !loginViewController.isVisiblePassword.value,
    keyboardType: TextInputType.emailAddress,
    readOnly: false,
    decoration: InputDecoration(
      filled: true,
      fillColor: MyApp.appEngine.themeController.getCurrentTheme().scaffoldBackgroundColor,
      labelText: hintText,
      prefixIcon:  GestureDetector(
          child: prefixIcon),
      suffixIcon: GestureDetector(
          onTap: (){
            loginViewController.isVisiblePassword.value = ! loginViewController.isVisiblePassword.value;
          },
          child: suffixIcon),
      focusedBorder: OutlineInputBorder(
        borderRadius:BorderRadius.circular(15.0),
        borderSide:  BorderSide(
          color: MyApp.appEngine.themeController.getCurrentTheme().indicatorColor,
          width: 2.0,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius:BorderRadius.circular(15.0),
        borderSide:  const BorderSide(
          color: AppColors.greyColor,
          width: 1.0,
        ),
      ),
      labelStyle:  TextStyle(
          color: MyApp.appEngine.themeController.getCurrentTheme().focusColor
      ),
    ),
  );


  *//*return TextFormField(
    controller: textController,
    enabled:textEnabled,
    focusNode: focusNode,
    style: const TextStyle(
      fontSize: 17,
      color: Colors.blue,
      fontWeight: FontWeight.w600,
    ),
    onChanged: (value) {

    },
    decoration: InputDecoration(
      focusColor: Colors.white,
      //add prefix icon
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      focusedBorder: OutlineInputBorder(
        borderSide:
        const BorderSide(color: Colors.blue, width: 1.0),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      fillColor: Colors.grey,
      hintText: hintText,
      //make hint text
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
      //create lable
      labelText: labelText,
      //lable style
      labelStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontFamily: "verdana_regular",
        fontWeight: FontWeight.w400,
      ),
    ),
  );*//*
}*/
Widget loadingPrimaryButton(BuildContext context){
  return Container(
    height: min(6.vh, 160),
    width:100.vw,
    margin: EdgeInsets.symmetric(horizontal:  min(10.vw, 80)),
    decoration: BoxDecoration(
      color: MyApp.appEngine.themeController.getCurrentTheme().indicatorColor,
      borderRadius: BorderRadius.circular(15),
    ),

    child:Center(child: SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        color: Colors.white,
        strokeWidth: 2,
      ),
    ),),

  );
}



Widget primaryButton(BuildContext context, String title){
  return Container(
    height: min(6.vh, 160),
    width:100.vw,
    margin: EdgeInsets.symmetric(horizontal:  min(10.vw, 80)
    ),
    decoration: BoxDecoration(
      color: Color.fromRGBO(204, 227, 146, 1),
      borderRadius: BorderRadius.circular(15),
    ),

    child:Center(child: Text(title,textAlign: TextAlign.center,style: TextStyle(color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor, fontSize: AppProfile.isWebOrDesktop ? 14: 20,fontFamily: 'Poppins'),),),

  );
}

Widget primaryDisableButton(BuildContext context, String title){
  return Container(
    height:6.vh,
    width:100.vw,
    margin: EdgeInsets.symmetric(horizontal:  AppProfile.isWebOrDesktop?80:10.vw),
    decoration: BoxDecoration(
      color: AppColors.greyColor,
      borderRadius: BorderRadius.circular(15),
    ),

    child:Center(child: Text(title,textAlign: TextAlign.center,style: TextStyle(color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,fontSize: 20),),),

  );
}
Widget drawerButtonLeft(BuildContext context){
  return SizedBox(
    height: 6.vh,width: 6.vh,
    // decoration: BoxDecoration(
    //     color: Color(0xFFFFFFFF),
    //     borderRadius: BorderRadius.circular(15),
    //     boxShadow: [
    //       BoxShadow(
    //           offset: Offset(0, 10),
    //           color: Color(0xFF000000).withOpacity(0.15),
    //           spreadRadius: 1,
    //           blurRadius: 10
    //       )
    //     ]
    // ),
    child: Icon(Icons.list,color: MyApp.appEngine.themeController.getCurrentTheme().highlightColor,size: 40.sp,),

  );
}
Widget drawerRightSideButtonWhiteBg(BuildContext context){
  return Container(
    height: 6.vh,width: 6.vh,
    decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
              offset: Offset(0, 10),
              color: Color(0xFF000000).withOpacity(0.15),
              spreadRadius: 1,
              blurRadius: 10
          )
        ]
    ),
    // child: Padding(
    //   padding: const EdgeInsets.all(14.0),
    //   child: SvgPicture.asset(
    //     'assets/svg/listIcon.svg',
    //     semanticsLabel: 'My SVG Image',
    //   ),
    // ),

  );
}
Widget backButtonWhiteBg(BuildContext context){
  return Container(
    height: 6.vh,width: 6.vh,
    decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
              offset: Offset(0, 10),
              color: Color(0xFF000000).withOpacity(0.15),
              spreadRadius: 2,
              blurRadius: 20
          )
        ]
    ),
    child: Padding(
      padding: const EdgeInsets.all(14.0),
      // child: SvgPicture.asset(
      //   'assets/svg/chevron-left.svg',
      //   semanticsLabel: 'My SVG Image',
      // ),
    ),

  );
}
Widget locationPickButton(BuildContext context,String locationName){
  return Container(
    height: 6.vh,
    decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
              offset: Offset(0, 10),
              color: Color(0xFF000000).withOpacity(0.15),
              spreadRadius: 2,
              blurRadius: 20
          )
        ]
    ),
    child: Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // SvgPicture.asset(
          //   'assets/svg/location.svg',
          //   semanticsLabel: 'My SVG Image',
          // ),
          Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Text(locationName,style: TextStyle(fontFamily: 'Poppins',color: Color.fromRGBO(56, 56, 56, 1),fontSize: 12.sp),),
          ),
          Icon(Icons.arrow_drop_down_outlined,size: 28,color: Color.fromRGBO(119, 119, 119, 1))
        ],
      ),
    ),

  );
}
Widget availableStatus(BuildContext context,String availableStatus){
  return Container(
    height: 4.vh,
    decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color.fromRGBO(126, 211, 34, 1))
    ),
    child: Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.circle,size: 10.sp,color: Color.fromRGBO(126, 211, 34, 1)),
          Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Text(availableStatus,style: TextStyle(fontFamily: 'Poppins',color: Color.fromRGBO(126, 211, 34, 1),fontSize: 8.sp),),
          ),
        ],
      ),
    ),

  );
}


/// OTP Text field


// OTP For Forgot Password
/// OTP Text field


// Forgot Password Text Field


Widget settingTitle(BuildContext context,String settingTitle){
  return  Text(settingTitle,style: TextStyle(fontSize: 14.sp,fontFamily: 'Poppins',color: Color.fromRGBO(151, 151, 151, 1),),);
}

// Setting Readable Text Design
Widget settingServerUI(BuildContext,String settingValue){
  return Container(
    alignment: Alignment.centerLeft,
    margin: EdgeInsets.only(top: 1.vh,bottom: 1.vh),
    height: 5.vh,width: 100.vw,
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromRGBO(250, 250, 252, 1),
        border: Border.all(color: const Color.fromRGBO(232, 232, 232, 1))
      // gradient: boxGradient,
    ),
    child:  Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: Text(settingValue,style: TextStyle(fontSize: 13.sp,color: settingValue.toString()=="Failed"?Colors.red:const Color.fromRGBO(125, 125, 125, 1),fontFamily: 'Poppins'),),
    ),

  );
}

Widget appBarWithBackButtonAndTitle(BuildContext context,String appBarTitle){
  return Container(
      margin: EdgeInsets.only(left: 5.vw),
      height: 8.vh,width: 100.vw,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: (){
              print("click on Setting Button");
              Get.back();
            },
            child: backButtonWhiteBg(context),
          ),
          Padding(
            padding:  EdgeInsets.only(left: 15.vw),
            child: Text(appBarTitle,style: TextStyle(fontFamily: 'Poppins',fontSize: 14.sp),),
          ),
        ],
      )
  );
}

Widget appBarWithSideMenuButton (BuildContext context,GlobalKey<ScaffoldState> scaffoldKey){
  return Container(
      margin: EdgeInsets.only(left: 5.vw),
      height: 8.vh,width: 100.vw,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: GestureDetector(
              onTap: (){
                print("click on Setting Button");
                scaffoldKey.currentState?.openDrawer();
              },
              child: drawerButtonLeft(context),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: GestureDetector(
              onTap: (){
                print("click on Location");
              },
              child: locationPickButton(context,"Riyadh,Saudi"),
            ),
          ),
          Spacer(),
          Padding(
            padding:  EdgeInsets.only(right: 4.vw),
            child: availableStatus(context,"Available"),
          ),
        ],
      )
  );
}

Widget listShimmerAdapter (BuildContext context, int index){
  return Container(
    margin: EdgeInsets.only(left: 3.vw,top: 1.vh,right: 3.vw),
    child: Column(
      children: [
        Row(
          children: [
            AnimatedShimmer(width: 6.vh, height: 6.vh,
              borderRadius: const BorderRadius.all(Radius.circular(25)),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:  EdgeInsets.only(left: 2.vw,right: 2.vw),
                  child:  AnimatedShimmer(width: 60.vw, height: 2.vh,
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                  ),
                ),
                SizedBox(height: 1.vh,),
                Padding(
                  padding:  EdgeInsets.only(left: 2.vw,right: 2.vw),
                  child: Row(
                    children: [
                      AnimatedShimmer(width: 20.vw, height: 1.vh,
                        borderRadius: const BorderRadius.all(Radius.circular(16)),
                      ),
                      SizedBox(width: 4.vw,),
                      AnimatedShimmer(width: 40.vw, height: 1.vh,
                        borderRadius: const BorderRadius.all(Radius.circular(16)),
                      ),

                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            AnimatedShimmer(width:2.vh, height: 2.vh,
              borderRadius: const BorderRadius.all(Radius.circular(16)),
            ),
          ],),
      ],
    ),
  );
}
Widget listSingleRowShimmerAdapter (BuildContext context, int index){
  return Container(
    height: 6.vh,
    margin: EdgeInsets.only(left: 4.vw,top: 1.vh,right: 4.vw),
    child: Column(
      children: [
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:  EdgeInsets.only(left: 2.vw,right: 2.vw),
                  child: AnimatedShimmer(width: 80.vw, height: 2.vh,
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                  ),
                ),
              ],
            ),
            const Spacer(),
            AnimatedShimmer(width:2.vh, height: 2.vh,
              borderRadius: const BorderRadius.all(Radius.circular(16)),
            ),
          ],),
      ],
    ),
  );
}
Widget adminItemListShimmerAdapter (BuildContext context, int index){
  return Container(
    margin: EdgeInsets.only(left: 5.vw,top: 1.vh,right: 5.vw),
    // color: Colors.grey.withOpacity(0.4),
    child: Column(
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AnimatedShimmer(
                width: 40.vw, height: 3.vh,
                borderRadius: const BorderRadius.all(Radius.circular(5)),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AnimatedShimmer(width:3.vh, height: 3.vh,
                borderRadius: const BorderRadius.all(Radius.circular(5)),
              ),
            ),
          ],),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: AnimatedShimmer(
            width: 90.vw, height: 0.3.vh,
            borderRadius: const BorderRadius.all(Radius.circular(5)),
          ),
        ),

      ],
    ),
  );
}



Widget profilePicDisplay(BuildContext context, String imagePath,double size,bool isOnline){
  return  Container(
    height: size.vh,
    width: size.vh,
    decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size.vh/2),
        border: Border.all(
            color: isOnline?Colors.green:Colors.red,
        )
    ),
    child: Padding(
      padding: EdgeInsets.all(AppProfile.isWebOrDesktop?0.1.vw:0.5.vw),
      child: ClipOval(child: Image.network(
        imagePath,fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          // Handle the error case (e.g., 403, 404)
          return  Center(
            child: CircularProgressIndicator(
              color: MyApp.appEngine.themeController.getCurrentTheme().secondaryHeaderColor,
            ),
          );
        },


      )),
    ),
  );
}
Widget buttonLoadingCommon(BuildContext context){
  return SizedBox(
    width: 100.vw,height: 6.vh,
    child: Stack(
      children: [
        Container(
          height: 6.vh,
          width: 100.vw,
          margin: EdgeInsets.only(left: 10.vw,right: 10.vw),
          decoration: BoxDecoration(
            color: MyApp.appEngine.themeController.getCurrentTheme().indicatorColor.withOpacity(0.8),
            borderRadius: BorderRadius.circular(15),
          ), // Center the loader
          child: Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white), // White loader for contrast
            ),
          ),
        ),
      ],

    ),
  );
}


// success snake bar
void successSnackbar(String title, String message) {
  Get.snackbar(
    title,
    message,
    backgroundColor:Color.fromRGBO(204, 227, 146, 1),
    colorText: Colors.black,
    snackPosition: SnackPosition.TOP,
    margin:  EdgeInsets.only(top:5, right: 10, left:AppProfile.isWebOrDesktop?50.vw:10),
    padding: const EdgeInsets.all(15),// Push it towards the right
    borderRadius: 8,
    duration: const Duration(seconds: 3),
    animationDuration: const Duration(milliseconds: 300),
    shouldIconPulse: false,
    isDismissible: true,
    messageText: Row(
      children: [
        Icon(Icons.check_circle, color: Colors.white, size:AppProfile.isWebOrDesktop?10.sp:30.sp),
        const SizedBox(width: 10),
        SizedBox(
          width: AppProfile.isWebOrDesktop?36.vw:70.vw,
          child: Text(message, style: const TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
}

void failureSnackbar(String title, String message) {
  Get.snackbar(
    title, // Title
    message, // Message
    backgroundColor: Color.fromRGBO(204, 227, 146, 0.8),// Background color
    colorText: Colors.black, // Text color
    snackPosition: SnackPosition.TOP, // Snackbar position
    margin:  EdgeInsets.only(top:5, right: 10, left:AppProfile.isWebOrDesktop?50.vw:10),
    padding: const EdgeInsets.all(15),// Push it towards the right
    borderRadius: 8,
    duration: const Duration(seconds: 3), // Duration of snackbar display
    animationDuration: Duration(milliseconds: 300), // Animation duration
    shouldIconPulse: false, // If the icon should pulse
    messageText: Row(
      children: [
        Icon(Icons.warning, color: Colors.white, size:AppProfile.isWebOrDesktop?10.sp:30.sp), // Icon
        const SizedBox(width: 10), // Add space between the icon and the message
        SizedBox(
            width: AppProfile.isWebOrDesktop?20.vw:70.vw,
            child: Text(message, style: TextStyle(color: Colors.black))), // Message text
      ],
    ),
  );
}
void normalSnackbar(String title, String message) {
  Get.snackbar(
    title, // Title
    message, // Message
    backgroundColor: Colors.deepOrangeAccent, // Background color
    colorText: Colors.white, // Text color
    snackPosition: SnackPosition.TOP, // Snackbar position
    margin:  EdgeInsets.only(top:5, right: 10, left:AppProfile.isWebOrDesktop?50.vw:10), // Margin around the snackbar
    padding: const EdgeInsets.all(15),
    borderRadius: 8, // Border radius
    duration: Duration(seconds: 3), // Duration of snackbar display
    animationDuration: Duration(milliseconds: 300), // Animation duration
    shouldIconPulse: false, // If the icon should pulse
    messageText: Row(
      children: [
        Icon(Icons.warning, color: Colors.white, size:AppProfile.isWebOrDesktop?10.sp:30.sp), // Ic
        const SizedBox(width: 10), // Add space between the icon and the message
        SizedBox(
            width: AppProfile.isWebOrDesktop?20.vw:70.vw,
            child: Text(message, style: TextStyle(color: Colors.white))), // Message text
      ],
    ),
  );
}
Widget loadingSpinner() {
  return Container(
    child: Padding(
      padding:  EdgeInsets.all(10),
      child: CircularProgressIndicator(color: Colors.grey,),
    ),
  );
}
Widget commonProceedButton(BuildContext context, tittle) {
  return Container(
        height: 5.vh,
        width: 75.vw,
        decoration: const BoxDecoration(

          color: Color.fromRGBO(204, 227, 146, 1),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child:  Center(child: Text(tittle,style: AppSession.appliedFontBold.copyWith(fontSize: 2.13.vh,color: Colors.white)),)
    );
}


/* TabBar controller */

/*
final GlobalKey<NavigatorState> firstTabNavKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> secondTabNavKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> thirdTabNavKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> forthTabNavKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> fifthTabNavKey = GlobalKey<NavigatorState>();


class TabBarController extends StatefulWidget
{
  TabBarControllerStatusUpdateInterface tabBarControllerStatusUpdateInterface = TabBarControllerStatusUpdateInterface();
  TabBarController({super.key});

  @override
  State<TabBarController> createState() => TabBarControllerState();
}
class TabBarControllerState extends State<TabBarController>
{
  ChatRecent chatRecent = const ChatRecent();
  CallRecent callRecent = const CallRecent();
  ContactList contactList = const ContactList();
  GroupList groupList = const GroupList();
  Settings settings = const Settings();

  @override
  Widget build(BuildContext context)
  {
    return CupertinoTabScaffold(
      controller:AppSession.tabBarController ,
      tabBar: CupertinoTabBar(
        onTap: (index){
          if(index == 0){

          }else if(index == 1){

          }
          else if(index == 2){

          }
          else if(index == 3){

          }
          else if(index == 4){

          }
         widget.tabBarControllerStatusUpdateInterface.tabLoadedOnScreen(index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            //title: Text('Tab 1'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            //title: Text('Tab 2'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_phone),
            //title: Text('Tab 3'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            //title: Text('Tab 3'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            //title: Text('Tab 3'),
          ),
        ],
      ),
      tabBuilder: (context, index)
      {
        if (index == 0) {
          return CupertinoTabView(
            navigatorKey: firstTabNavKey, navigatorObservers: [MyApp.chatRecentObserver],
            builder: (BuildContext context) => chatRecent,
          );
        } else if (index == 1) {
          return CupertinoTabView(
            navigatorKey: secondTabNavKey,
            navigatorObservers: [MyApp.callObserver],
            builder: (BuildContext context) => callRecent,
          );
        } else if (index == 2) {
          return CupertinoTabView(
            navigatorKey: thirdTabNavKey,
            navigatorObservers: [MyApp.contactObserver],
            builder: (BuildContext context) => contactList,
          );
        } else if (index == 3) {
          return CupertinoTabView(
            navigatorKey: forthTabNavKey,
            navigatorObservers: [MyApp.groupObserver],
            builder: (BuildContext context) => groupList,
          );
        }
        else {
          return CupertinoTabView(
            navigatorKey: fifthTabNavKey,
            navigatorObservers: [MyApp.settingsObserver],
            builder: (BuildContext context) => settings,
          );
        }
      },
    );
  }

  @override
  void dispose()
  {
    super.dispose();
  }

  void setTabIndex(int index)
  {
    setState(() {

    });
  }
}

class TabBarControllerStatusUpdateInterface
{
  void tabLoadedOnScreen(int tabIndex){}
}*/