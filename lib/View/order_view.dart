import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:kleo/Controller/cart_view_controller.dart';
import 'package:kleo/Controller/order_view_controller.dart';
import 'package:kleo/View/orderComplete_View.dart';
late Size screensize;

class OrderViewScreen extends StatelessWidget {
  final orderviewController = Get.put(OrderViewController());
  final cartViewController = Get.put(CartViewController());
  bool isCompleted = true;
  OrderViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    screensize=MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title:
          textView(context),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            textValue(context),
            SizedBox(height: 15),
            allBearListView(context),
            SizedBox(height: 15),
            SizedBox(height: 15),
            pourButton(context),
          ],
        ),
      ),
    );
  }
  Widget textView(BuildContext context){
    return Text(
      "Order Progress",
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );
  }
  Widget textValue(BuildContext context){
    return Container(
      height: 120,
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          buildRow("Order", "1324424"),

          buildRow("Machine", "0th00078"),
        ],
      ),
    );
  }

  Widget allBearListView(BuildContext context){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(
        height: screensize.height*0.6,
        width: double.infinity,
        child: ListView.builder(
          itemCount: cartViewController.cartOrder.length,
          itemBuilder: itemProduct,
        ),
      ),
    );
  }


  Widget pourButton(BuildContext context){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(width: 400,height: 55,
        child: ElevatedButton(
          onPressed: () {
            Get.to(OrdercompleteViewScreen());
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromRGBO(204, 227, 146, 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              )
          ),
          child: Text(
            "Pour",
            style: TextStyle(
              fontSize: 18,color: Colors.white,
            ) ,
          ),
        ),
      ),
    );
  }
  Widget buildRow(String label, String value) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 25,
              fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Text(
          value,
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
  Widget itemProduct(BuildContext context, int index) {
    final orderItem = cartViewController.cartOrder[index];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 1, vertical: 6),
      child: Container(
        height: screensize.height*0.12,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Colors.grey.shade300, width: 1),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 10),
            Container(
              height: 70,
              width: 80,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300,width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(
                orderItem['image']!,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 90,
                  width: 130,
                  color: Colors.grey[300],
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 25),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          orderItem['name']!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text("Pouring : 1")
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Container(
            //   height: 30,
            //   width: 100,
            //   alignment: Alignment.center,
            //   decoration: BoxDecoration(
            //     color: orderItem["status"]=="complete"?
            //     Colors.green:
            //     Colors.red,
            //     borderRadius: BorderRadius.circular(5),
            //   ),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //     children: [
            //       Icon(orderItem["status"]=="complete"?
            //           Icons.check_circle:
            //           Icons.pending,
            //         color: Colors.white,
            //       ),
            //       Text(orderItem["status"]!,
            //         style: TextStyle(color: Colors.white),),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
  Widget itemProduct1(BuildContext context, int index) {
    final orderItem = orderviewController.Order1[index];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 1, vertical: 6),
      child: Container(
        height: 100,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Colors.grey.shade300, width: 1),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 10),
            Container(
              height: 70,
              width: 80,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300,width: 1),
                borderRadius:BorderRadius.circular(10)
              ),
              child: Image.asset(
                orderItem['image']!,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 90,
                  width: 130,
                  color: Colors.grey[300],
                ),
              ),
            ),
            SizedBox(width:10),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 25),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          orderItem['name']!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text("Pouring : 1")
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: 30,
              width: 100,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: orderItem["status"]=="complete"?
                Colors.green:
                Colors.red,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(orderItem["status"]=="complete"?
                  Icons.check_circle:
                  Icons.pending,
                    color: Colors.white,
                  ),
                  Text(orderItem["status"]!,
                    style: TextStyle(color: Colors.white),),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
