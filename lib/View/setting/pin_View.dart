import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:kleo/View/setting/setting_View.dart';

import '../../Controller/pin_View_Controller.dart';
late Size screensize;

class PinViewScreen extends StatelessWidget{
  final pinViewController = Get.put(PinViewController());
  PinViewScreen({super.key});
  @override
  Widget build(BuildContext context){
    screensize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(204, 227, 146, 1),
        title: Text(
            "Pin",
          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      backgroundColor: Colors.white,
      body: Container(
        height: 775,
        width: double.infinity,
        child: Column(
          children: [
            SizedBox(height: 20),
            textView(context),
            SizedBox(height: 20),
            PinInput(context),
            SizedBox(height: 190),
            keyPadView(context),
            enterButton(),
          ],
        ),
      ),
    );
  }
  Widget textView(BuildContext context) {
    return Text(
        "Please Enter Pin",
      style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),
    );
  }

  Widget PinInput(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 55),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            width: 50,
            child: TextFormField(
              obscureText: true,
              obscuringCharacter: '●',
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color.fromRGBO(204, 227, 146, 1),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            width: 50,
            child: TextFormField(
              obscureText: true,
              obscuringCharacter: '●',
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color.fromRGBO(204, 227, 146, 1),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            width: 50,
            child: TextFormField(
              obscureText: true,
              obscuringCharacter: '●',
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color.fromRGBO(204, 227, 146, 1),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            width: 50,
            child: TextFormField(
              obscureText: true,
              obscuringCharacter: '●',
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color.fromRGBO(204, 227, 146, 1),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget keyPadView(BuildContext context) {
    return Expanded(
      // height: screensize.height*0.50,
      child: GridView.builder(
        padding:  EdgeInsets.symmetric(horizontal: 15),
        itemCount: pinViewController.Order.length,
        physics:  NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
          childAspectRatio: 1.5,
          ),
          itemBuilder: itemProduct,
      ),
    );
  }

  Widget itemProduct(BuildContext context, int index) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 1, vertical: 1),
      child: Container(
        height: 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.grey),
        ),
        child: Image.asset(
          pinViewController.Order[index]['image'] ??'',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
  Widget enterButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: () {
            Get.to(() => (SettingViewScreen()));
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromRGBO(204, 227, 146, 1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            "Enter",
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