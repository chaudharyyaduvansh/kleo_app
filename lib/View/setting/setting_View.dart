import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kleo/View/setting/pinSetting_View.dart';

import '../../Controller/settingController/setting_View_Controller.dart';
import 'machinePage_View.dart';
import 'orderHistory_View.dart';

late Size screensize;

class SettingViewScreen extends StatelessWidget {
  final SettingViewController settingViewController = Get.put(SettingViewController());

  SettingViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    screensize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(204, 227, 146, 1),
        title: text1(context),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30,vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            text2(context),
            SizedBox(height: 20),
            text3(context),
            SizedBox(height: 20),
            text4(context),
            SizedBox(height: 20),
            text5(context),
            SizedBox(height: 20),
            text6(context),
            SizedBox(height: 20),
            text7(context),
            SizedBox(height: 20),
            text8(context),
          ],
        ),
      ),
    );
  }

  Widget text1(BuildContext context) {
    return Text(
      "Settings",
      style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
    );
  }

  Widget text2(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: Color.fromRGBO(204, 227, 146, 1),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "ank00018",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OrderHistoryViewScreen()),
              );
            },
            child: Container(
              height: 30,
              width: 40,
              decoration: BoxDecoration(
                color: Color.fromRGBO(204, 227, 146, 1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.black),
                  Icon(Icons.arrow_forward_ios_sharp, size: 16, color: Colors.black),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget text3(BuildContext context) {
    return Container(
      padding:EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: Color.fromRGBO(204, 227, 146, 1),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "Machine List",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          InkWell(
            onTap: () {
              Get.to(() => MachinePageViewScreen());
            },
            borderRadius: BorderRadius.circular(20), // ripple effect radius
            child:Padding(
              padding: EdgeInsets.all(4.0),
              child: Icon(
                Icons.arrow_forward_ios_sharp,
                size: 18,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget text4(BuildContext context) {
    return Obx(() => TextField(
      controller: settingViewController.usernameController,
      readOnly: true,
      style:TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide:BorderSide(
            color: Color.fromRGBO(204, 227, 146, 1),
            width: 1.5,
          ),
        ),
        contentPadding:EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        suffixIcon: Padding(
          padding:EdgeInsets.only(right: 8.0),
          child: Switch(
            value: settingViewController.isOn.value,
            onChanged: (val) => settingViewController.isOn.value = val,
          ),
        ),
      ),
    ));
  }
  Widget text5(BuildContext context) {
    return Container(
      padding:EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color:Color.fromRGBO(204, 227, 146, 1),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "Pour Time Diff...",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Obx(() {
            return DropdownButton<String>(
              value: settingViewController.selectedPourTime.value,
              icon:Icon(Icons.arrow_drop_down),
              underline:SizedBox(),
              style:TextStyle(fontSize: 14, color: Colors.black),
              items: settingViewController.pourOptions
                  .map((option) => DropdownMenuItem<String>(
                value: option,
                child: Text(option),
              ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  settingViewController.selectedPourTime.value = value;
                }
              },
            );
          }),
        ],
      ),
    );
  }

  Widget text6(BuildContext context) {
    return Container(
      padding:EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color:Color.fromRGBO(204, 227, 146, 1),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            "Vat Per",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            width: 60,
            height: 35,
            child: TextField(
              controller: settingViewController.vatController,
              keyboardType: TextInputType.number,
              style:TextStyle(fontSize: 14),
              decoration:InputDecoration(
                labelText: "VAT %",
                labelStyle: TextStyle(fontSize: 10),
                contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(
            width: 90,
            height: 35,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor:Color.fromRGBO(204, 227, 146, 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child:Text(
                "Save",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget text7(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding:EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(
            color:Color.fromRGBO(204, 227, 146, 1),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children:[
            Expanded(
              child: Text(
                "Manual Pouring",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Icon(Icons.add, size: 18, color: Colors.black),
          ],
        ),
      ),
    );
  }

  Widget text8(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding:EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(
            color:Color.fromRGBO(204, 227, 146, 1),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children:[
            Expanded(
              child: Text(
                "Change Pin",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            InkWell(
              onTap: () {
                Get.to(() => PinSettingViewScreen());
              },
              borderRadius: BorderRadius.circular(20), // ripple effect radius
              child:Padding(
                padding: EdgeInsets.all(4.0),
                child: Icon(
                  Icons.add,
                  size: 18,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
