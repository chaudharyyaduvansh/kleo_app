import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:kleo/View/home_view.dart';


import '../Controller/cart_view_controller.dart';
import '../Controller/home_view_controller.dart';
late Size screensize;


class OrdercompleteViewScreen extends StatelessWidget {
  final cartViewController = Get.put(CartViewController());

  OrdercompleteViewScreen({super.key});

  double get subtotal {
    return cartViewController.cartOrder.fold(0, (sum, item) =>
    sum +
        (item['price'] as double) * (item['quantity'] as int));
  }

  double get shipping => 0;

  double get total => subtotal + shipping;

  @override
  Widget build(BuildContext context) {
    screensize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          textView(context),
          SizedBox(height: 15),
          listView(context),
          SizedBox(height: 5),
          labelValue(context),
          labelValue1(context),
          orderAgain(context),
        ],
      ),
    );
  }
  Widget textView(BuildContext context){
    return Column(
      children: [
        Text("Thank You",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.green),
        ),
        SizedBox(height: 10),
        Text("Order Complete",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black),)
      ],
    );
  }
  Widget listView(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(
        height: screensize.height*0.52,
        width: double.infinity,
        child: ListView.builder(
          itemCount: cartViewController.cartOrder.length,
          itemBuilder: _itemProduct,
        ),
      ),
    );
  }

  Widget labelValue(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      child: Container(
        height: 70,
        decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.grey.shade300, width: 1),
            )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            rowWithLabelAndValue("SubTotal", "\$${subtotal.toStringAsFixed(2)}"),
            SizedBox(height: 6),
            rowWithLabelAndValue("Shipping", "\$00"),
          ],
        ),
      ),
    );
  }
  Widget labelValue1(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(color: Colors.grey.shade300, width: 1,)
            )
        ),
        child: LabelAndValue("Total", "\$${total.toStringAsFixed(2)}"),
      ),
    );
  }
  Widget orderAgain(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(width: 370, height: 55,
        child: ElevatedButton(
          onPressed: () {
            final homeController = Get.find<HomeViewController>();
            homeController.refreshQuantity();
            Get.to(() => HomeViewScreen());
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromRGBO(204, 227, 146, 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              )
          ),
          child: Text(
            "Order Again",
            style: TextStyle(
              fontSize: 18, color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget rowWithLabelAndValue(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 22),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget LabelAndValue(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 22),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget AndValue(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
              ),
            ),
            SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _itemProduct(BuildContext context, int index) {
    final controller = Get.put(CartViewController());
    final order = controller.cartOrder[index];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 1, vertical: 6),
      child: Container(
        height: 140,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Colors.grey.shade300, width: 1),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image
            Image.asset(
              order['image'] ?? '',
              height: 100,
              width: 130,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 100,
                width: 130,
                color: Colors.grey[300],
                child: Icon(Icons.broken_image),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order['name'] ?? '',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "\$${(order['price'] as double).toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(width: 12),
                      Text(
                        order['quantity'].toString() ??'',
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}