import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kleo/View/confirmPayment_View.dart';

import '../Controller/cart_view_controller.dart';
late Size screenSize;

class CartViewScreen extends StatelessWidget {
 final cartViewController = Get.put(CartViewController());

  CartViewScreen({super.key});
  double get subtotal {
    return cartViewController.cartOrder.fold(0, (sum, item) =>
    sum +
        (item['price'] as double) * (item['quantity'] as int));
  }

  double get shipping => 0;

  double get total => subtotal + shipping;

  @override
  Widget build(BuildContext context) {
    screenSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Shopping Cart",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          itemCountText(),
          itemsListView(),
          SizedBox(height: 10),
          priceSummary(),
          SizedBox(height: 15),
          payButton(),
        ],
      ),
    );
  }

  Widget itemCountText() {
    return Container(
      alignment: Alignment.center,
      height: 40,
      width: double.infinity,
      color: Colors.grey[100],
      child: Text(
        "${cartViewController.cartOrder.length} Items",
        style:  TextStyle(fontSize: 17, color: Colors.grey),
      ),
    );
  }

  Widget itemsListView() {
    return Container(
      height: screenSize.height * 0.6,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: ListView.builder(
          itemCount: cartViewController.cartOrder.length,
          itemBuilder: _itemProduct,
        ),
      ),
    );
  }

  Widget priceSummary() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _rowWithLabelAndValue("Subtotal", "\$${subtotal.toStringAsFixed(2)}"),
          SizedBox(height: 6),
          _rowWithLabelAndValue("Shipping", "\$${shipping.toStringAsFixed(2)}"),
          SizedBox(height: 6),
          _rowWithLabelAndValue(
            "Total",
            "\$${total.toStringAsFixed(2)}",
          ),
        ],
      ),
    );
  }

  Widget payButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: () {
            Get.to(() => ConfirmPaymentViewScreen(totalAmount: total));
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromRGBO(204, 227, 146, 1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            "Pay Now",
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _rowWithLabelAndValue(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 18)),
        Text(
          value,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      quantityButton(
                        icon: Icons.remove,
                        onPressed: () => controller.decrementQuantity(index),
                      ),
                      SizedBox(width: 12),
                      Text(
                        order['quantity'].toString() ??'',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromRGBO(204, 227, 146, 1),
                        ),
                      ),
                      SizedBox(width: 12),
                      quantityButton(
                        icon: Icons.add_rounded,
                        onPressed: () => controller.incrementQuantity(index),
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

  Widget quantityButton({required IconData icon, required VoidCallback onPressed}) {
    return Container(
      padding:  EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color:  Color.fromRGBO(204, 227, 146, 1),
      ),
      child: IconButton(
        icon: Icon(icon),
        color: Colors.white,
        onPressed: onPressed,
      ),
    );
  }
}
