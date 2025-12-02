import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Controller/settingController/createMachine_View_Controller.dart';
 late Size screensize;

class CreateMachineViewScreen extends StatelessWidget {
  CreateMachineViewScreen({Key? key}) : super(key: key);


  final CreateMachineController controller = Get.put(CreateMachineController());

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(204, 227, 146, 1),
        title: textView(context),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              idView(context),
              SizedBox(height: 10),
              addressView(context),
              SizedBox(height: 10),
              cityTextField(context),
              SizedBox(height: 15),
              beerNameRow(context),
              SizedBox(height: 10),
              Row(
                children: [
                  Obx(() => B1LView(
                    context,
                    controller.selectedValue1.value,
                    controller.setSelectedValue1,
                  )),
                  SizedBox(width: 22),
                  Obx(() => B1RView(
                    context,
                    controller.selectedValue2.value,
                    controller.setSelectedValue2,
                  )),
                  SizedBox(width: 15),
                ],
              ),
              Row(
                children: [
                  Obx(() => B2LView(
                    context,
                    controller.selectedValue3.value,
                    controller.setSelectedValue3,
                  )),
                  SizedBox(width: 22),
                  Obx(() => B2LView(
                    context,
                    controller.selectedValue4.value,
                    controller.setSelectedValue4,
                  )),
                ],
              ),
              Row(
                children: [
                  Obx(() => B3LView(
                    context,
                    controller.selectedValue5.value,
                    controller.setSelectedValue5,
                  )),
                  SizedBox(width: 22),
                  Obx(() => B3RView(
                    context,
                    controller.selectedValue6.value,
                    controller.setSelectedValue6,
                  )),
                ],
              ),
              SizedBox(height: 30),
              updateButton(),
              SizedBox(height: 20),
              chooseMachineButton(),
            ],
          ),
        ),
      ),
    );
  }
  Widget textView(BuildContext context){
    return Text(
      "Create Machine",
      style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
    );
  }

  Widget idView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Machine Id",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        SizedBox(height: 10),
        TextFormField(
          decoration: InputDecoration(
            hintText: "27sgg8277",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
          ),
        ),
      ],
    );
  }

  Widget addressView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Address",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        SizedBox(height: 10),
        TextFormField(
          decoration: InputDecoration(
            hintText: "Your Address",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
          ),
        ),
        SizedBox(height: 10),
      ],
    );
  }

  Widget cityTextField(BuildContext context ) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: "City",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
      ),
    );
  }

  Widget beerNameRow(BuildContext context ) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            decoration: InputDecoration(
              hintText: "Beer Name",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
              contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
            ),
          ),
        ),
        SizedBox(width: 15),
        Expanded(
          child: TextFormField(
            decoration: InputDecoration(
              hintText: "Beer Name",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
              contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
            ),
          ),
        ),
      ],
    );
  }

  Widget B1LView(BuildContext context, String selectedValue, void Function(String) onChanged) {
    final List<String> dropdownItems = ['1\\2 Pint', '1 pint', '2 Pint'];
    final screenSize = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 15),
        Container(
          width: 150,
          child: Text(
            "B1L",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        SizedBox(height: 8),
        Container(
          height: 55,
          width: screenSize.width * 0.42,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              SizedBox(width: 5),
              Container(
                width: 70,
                height: 40,
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    border: OutlineInputBorder(),
                  ),
                  style: TextStyle(fontSize: 12),
                  keyboardType: TextInputType.number,
                ),
              ),
              SizedBox(width: 8),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        child: Text(
                          selectedValue,
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      Container(
                        height: 50,
                        width: 45,
                        color: Color.fromRGBO(204, 227, 146, 1),
                        child: PopupMenuButton<String>(
                          icon: Icon(Icons.arrow_drop_down),
                          onSelected: onChanged,
                          itemBuilder: (BuildContext context) {
                            return dropdownItems.map((String value) {
                              return PopupMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget B1RView(BuildContext context, String selectedValue, void Function(String) onChanged) {
    final List<String> dropdownItems = ['1\\2 Pint', '1 pint', '2 Pint'];
    final screenSize = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 15),
        Container(
          width: 150,
          child: Text(
            "B1R",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        SizedBox(height: 8),
        Container(
          height: 55,
          width: screenSize.width * 0.44,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              SizedBox(width: 5),
              Container(
                width: 70,
                height: 40,
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    border: OutlineInputBorder(),
                  ),
                  style: TextStyle(fontSize: 12),
                  keyboardType: TextInputType.number,
                ),
              ),
              SizedBox(width: 8),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        child: Text(
                          selectedValue,
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      SizedBox(width: 8),
                      Container(
                        height: 50,
                        width: 45,
                        color: Color.fromRGBO(204, 227, 146, 1),
                        child: PopupMenuButton<String>(
                          icon: Icon(Icons.arrow_drop_down),
                          onSelected: onChanged,
                          itemBuilder: (BuildContext context) {
                            return dropdownItems.map((String value) {
                              return PopupMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget B2LView(BuildContext context, String selectedValue, void Function(String) onChanged) {
    final List<String> dropdownItems = ['1\\2 Pint', '1 pint', '2 Pint'];
    final screenSize = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 15),
        Container(
          width: 150,
          child: Text(
            "B2L",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        SizedBox(height: 8),
        Container(
          height: 55,
          width: screenSize.width * 0.44,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              SizedBox(width: 5),
              Container(
                width: 70,
                height: 40,
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    border: OutlineInputBorder(),
                  ),
                  style: TextStyle(fontSize: 12),
                  keyboardType: TextInputType.number,
                ),
              ),
              SizedBox(width: 8),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        child: Text(
                          selectedValue,
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      SizedBox(width: 8),
                      Container(
                        height: 50,
                        width: 45,
                        color: Color.fromRGBO(204, 227, 146, 1),
                        child: PopupMenuButton<String>(
                          icon: Icon(Icons.arrow_drop_down),
                          onSelected: onChanged,
                          itemBuilder: (BuildContext context) {
                            return dropdownItems.map((String value) {
                              return PopupMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget B2RView(BuildContext context, String selectedValue, void Function(String) onChanged) {
    final List<String> dropdownItems = ['1\\2 Pint', '1 pint', '2 Pint'];
    final screenSize = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 15),
        Container(
          width: 150,
          child: Text(
            "B2R",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        SizedBox(height: 8),
        Container(
          height: 55,
          width: screenSize.width * 0.44,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              SizedBox(width: 5),
              Container(
                width: 70,
                height: 40,
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    border: OutlineInputBorder(),
                  ),
                  style: TextStyle(fontSize: 12),
                  keyboardType: TextInputType.number,
                ),
              ),
              SizedBox(width: 8),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        child: Text(
                          selectedValue,
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      SizedBox(width: 8),
                      Container(
                        height: 50,
                        width: 45,
                        color: Color.fromRGBO(204, 227, 146, 1),
                        child: PopupMenuButton<String>(
                          icon: Icon(Icons.arrow_drop_down),
                          onSelected: onChanged,
                          itemBuilder: (BuildContext context) {
                            return dropdownItems.map((String value) {
                              return PopupMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget B3LView(BuildContext context, String selectedValue, void Function(String) onChanged) {
    final List<String> dropdownItems = ['1\\2 Pint', '1 pint', '2 Pint'];
    final screenSize = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 15),
        Container(
          width: 150,
          child: Text(
            "B3L",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        SizedBox(height: 8),
        Container(
          height: 55,
          width: screenSize.width * 0.44,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              SizedBox(width: 5),
              Container(
                width: 70,
                height: 40,
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    border: OutlineInputBorder(),
                  ),
                  style: TextStyle(fontSize: 12),
                  keyboardType: TextInputType.number,
                ),
              ),
              SizedBox(width: 8),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        child: Text(
                          selectedValue,
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      SizedBox(width: 8),
                      Container(
                        height: 50,
                        width: 45,
                        color: Color.fromRGBO(204, 227, 146, 1),
                        child: PopupMenuButton<String>(
                          icon: Icon(Icons.arrow_drop_down),
                          onSelected: onChanged,
                          itemBuilder: (BuildContext context) {
                            return dropdownItems.map((String value) {
                              return PopupMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget B3RView(BuildContext context, String selectedValue, void Function(String) onChanged) {
    final List<String> dropdownItems = ['1\\2 Pint', '1 pint', '2 Pint'];
    final screenSize = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 15),
        Container(
          width: 150,
          child: Text(
            "B3R",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        SizedBox(height: 8),
        Container(
          height: 55,
          width: screenSize.width * 0.44,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              SizedBox(width: 5),
              Container(
                width: 70,
                height: 40,
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    border: OutlineInputBorder(),
                  ),
                  style: TextStyle(fontSize: 12),
                  keyboardType: TextInputType.number,
                ),
              ),
              SizedBox(width: 8),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        child: Text(
                          selectedValue,
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                      SizedBox(width: 8),
                      Container(
                        height: 50,
                        width: 45,
                        color: Color.fromRGBO(204, 227, 146, 1),
                        child: PopupMenuButton<String>(
                          icon: Icon(Icons.arrow_drop_down),
                          onSelected: onChanged,
                          itemBuilder: (BuildContext context) {
                            return dropdownItems.map((String value) {
                              return PopupMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }



  Widget updateButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(
        width: 370,
        height: 55,
        child: ElevatedButton(
          onPressed: () {
            // Add your navigation or submission logic here
            Get.to(() {});
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromRGBO(204, 227, 146, 1),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text(
            "Create",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget chooseMachineButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(
        width: 370,
        height: 55,
        child: ElevatedButton(
          onPressed: () {
            // Add your navigation logic here
            Get.to(() {});
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            side: BorderSide(color: Color.fromRGBO(204, 227, 146, 1), width: 2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text(
            "Choose Machine",
            style: TextStyle(fontSize: 18, color: Color.fromRGBO(204, 227, 146, 1)),
          ),
        ),
      ),
    );
  }
}
