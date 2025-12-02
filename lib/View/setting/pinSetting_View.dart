import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:kleo/View/setting/setting_View.dart';

import '../confirmPayment_View.dart';

late Size screensize;

class PinSettingViewScreen extends StatelessWidget {
   PinSettingViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    screensize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(204, 227, 146, 1),
        title: titalText(context),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30,vertical: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8),
            pinText(context),
            SizedBox(height: 5),
            textField(context),
            SizedBox(height: 20),
            setPinButton(context),
          ],
        ),
      ),
    );
  }
  Widget titalText(BuildContext context){
    return Text(
        "Pin Setting",
      style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),
    );
  }
  Widget pinText(BuildContext context){
    return Text(
        "Set Pin",
      style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),
    );
  }
  Widget textField(BuildContext context){
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(5),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Enter Password",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              )
            ),
          ) ,
        ),
        SizedBox(height: 15),
        Padding(
          padding: EdgeInsets.all(5),
          child: TextField(
            decoration: InputDecoration(
                hintText: "Enter Pin",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
            ),
          ) ,
        ),
        SizedBox(height: 15),
        Padding(
          padding: EdgeInsets.all(5),
          child: TextField(
            decoration: InputDecoration(
                hintText: "Confirm Pin",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
            ),
          ) ,
        )
      ],
    );
  }
  Widget setPinButton(BuildContext context){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: () {
            Get.to(() => SettingViewScreen());
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromRGBO(204, 227, 146, 1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            "Set Pin",
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
