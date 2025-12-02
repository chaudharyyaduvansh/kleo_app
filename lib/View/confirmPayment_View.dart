import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:kleo/Controller/confirmPayment_View_Controller.dart';


import 'order_view.dart';

late Size screensize;

class ConfirmPaymentViewScreen extends StatelessWidget {
  final confirmPaymentViewController = Get.put(ConfirmPaymentViewController());
  final double totalAmount;
  ConfirmPaymentViewScreen({Key? key, required this.totalAmount}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    screensize=MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          imageContainer(context),
          SizedBox(height: 15),
          valueText(context),
          SizedBox(height: 30),
          // PinInput(context),
          SizedBox(height:50),
          // confirmButton(context),
          Spacer(),
          SizedBox(height:280,
            // child:
            //   gridView(context),
          ),
        ],
      ),
    );
  }
  Widget imageContainer(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 25, right: 25, top: 70, bottom: 10),
      child: GestureDetector(
        onTap: () {
          print("Image tapped");
          Get.to(OrderViewScreen());
        },
        child: Container(
          height: 160,
          width: 360,
          color: Color.fromRGBO(204, 227, 146, 1),
          child: Image.asset("assets/images/pay.png"),
        ),
      ),
    );
  }

  Widget valueText(BuildContext context) {
    return Center(
      child: Text(
        "\$${totalAmount.toStringAsFixed(2)}",
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),
    );
  }
  Widget confirmButton(BuildContext context){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(width: 350,height: 55,
        child: ElevatedButton(
          onPressed: () {
           // Get.to( ());
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromRGBO(204, 227, 146, 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              )
          ),
          child: Text(
            "Confirm",
            style: TextStyle(
              fontSize: 18,color: Colors.white,
            ) ,
          ),
        ),
      ),
    );
  }
  Widget gridView(BuildContext context){
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 15,),
      itemCount: confirmPaymentViewController.Order.length,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing:5,
        mainAxisSpacing: 5,
        childAspectRatio: 1.7,
      ),
      itemBuilder: itemProduct,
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
              decoration: InputDecoration(
                hintText: "1",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Container(
            width: 50,
            child: TextFormField(
              decoration: InputDecoration(
                hintText: "4",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Container(
            width: 50,
            child: TextFormField(
              decoration: InputDecoration(
                hintText: "",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Container(
            width: 50,
            child: TextFormField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget itemProduct(BuildContext context, int index) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 1, vertical: 1),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.grey),
        ),
        child: Image.asset(
          confirmPaymentViewController.Order[index]['image']!,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

