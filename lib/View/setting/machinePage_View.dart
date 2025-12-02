import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:kleo/View/setting/updateMachine_View.dart';


import '../../Controller/settingController/machinePage_View_controller.dart';
import 'createMachine_View.dart';

late Size screensize;

class MachinePageViewScreen extends StatelessWidget{
  final machinePageViewController = Get.put(MachinepageViewController());
  MachinePageViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    screensize=MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(204, 227, 146, 1),
        title:
          text(context),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body:
        gridView(context),
    );
  }
  Widget text(BuildContext context){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Machine List Page(Admin)",
            style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),
          ),
          Row(
            children: [
              GestureDetector(
                onDoubleTap: () {
                  print('Icon double tapped!');
                  Get.to(CreateMachineViewScreen());
                },
                child: Container(
                  height: 40,
                  width: 40,
                  child: Icon(Icons.ad_units_outlined,size: 25,)
                )
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget gridView(BuildContext context){
    return  Padding(
      padding:  EdgeInsets.symmetric(horizontal: 10,vertical: 25),
      child: SizedBox(
        height: screensize.height * 0.6,
        width: 400,
        child: GridView.builder(
          itemCount: machinePageViewController.MachineList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing:10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.75,
          ),
          itemBuilder: itemProduct,
        ),
      ),
    );
  }
  Widget itemProduct(BuildContext context, int index) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      child: Container(
        height: 200,
        width: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Padding(
          padding: EdgeInsets.only(top: 20),
          child: Column(
            children: [
              Text(
                machinePageViewController.MachineList[index]['machine_id'],
                style: TextStyle(
                  fontSize: 25,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Text(
                  machinePageViewController.MachineList[index]['machine_address'],
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.blue,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min, // Makes row size wrap content
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_pin,
                        size: 16,
                        color: Colors.redAccent,
                      ),
                      SizedBox(width: 4),
                      Text(
                        machinePageViewController.MachineList[index]['Haridwar'] ?? '',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      machinePageViewController.MachineList[index]['left_beer_name'] ?? '',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      machinePageViewController.MachineList[index]['left_beer_name'] ?? '',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 1,
                width: 140,
                color: Colors.grey.shade300,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      machinePageViewController.MachineList[index]['name3'] ?? '',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.yellow[700],
                      ),
                    ),
                    Text(
                      machinePageViewController.MachineList[index]['right_beer_name'] ?? '',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 4),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: SizedBox(width: 400,height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.to(UpdateMachineViewScreen());
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromRGBO(204, 227, 146, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        )
                    ),
                    child: Text(
                      "Edit",
                      style: TextStyle(
                        fontSize: 18,color: Colors.white,
                      ) ,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget LabelAndValue(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 16),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color.fromRGBO(194, 156, 29, 1)
          ),
        ),
      ],
    );
  }
  Widget andLabelAndValue(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 16),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color.fromRGBO(194, 156, 29, 1)
          ),
        ),
      ],
    );
  }
}