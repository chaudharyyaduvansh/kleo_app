import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kleo/Controller/cart_view_controller.dart';
import 'package:kleo/View/setting/pin_View.dart';
import '../Controller/home_view_controller.dart';

import 'cart_view.dart';
late Size screenSize;

class HomeViewScreen extends StatelessWidget {
  final HomeViewController homeViewController = Get.put(HomeViewController());
  final CartViewController cartViewController = Get.put(CartViewController());

  HomeViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    screenSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onDoubleTap: () {
                    print('Image double tapped!');
                    Get.to(PinViewScreen());
                    },
                  child: Image.asset("assets/images/kleo.png"),
                ),
                Row(
                  children: [
                    Icon(Icons.language_outlined, color: Colors.grey),
                    SizedBox(width: 16),
                    Icon(Icons.notifications, color: Colors.red),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            locationContainer(),
            SizedBox(height: screenSize.height * 0.01),
            orderText(),
            SizedBox(height: screenSize.height * 0.02),
            ordersGrid(screenSize),
            payButton(context, screenSize),
          ],
        ),
      ),
    );
  }

  Widget locationContainer() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      child: Container(
        height: screenSize.height * 0.05,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset("assets/images/location.png"),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Bengaluru",
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  "BTM Layout, 500628",
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget orderText() {
    return Container(
      height: screenSize.height * 0.025,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 25),
            child: Text(
              "Order",
              style: TextStyle(fontSize: screenSize.height * 0.024,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 25),
            child: Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey,
            ),
          )
        ],
      ),
    );
  }

  Widget ordersGrid(Size screenSize) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(
        height: screenSize.height * 0.67,
        width: screenSize.width,
        child: Obx(() {
          return GridView.builder(
            itemCount: homeViewController.orders.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.70,
            ),
            itemBuilder: (context, index) => _itemProduct(index),
          );
        }),
      ),
    );
  }

  Widget _itemProduct(int index) {
    final order = homeViewController.orders[index];
    final RxBool favorite = order['favorite'];
    final RxInt quantity = order['quantity'];
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: Border.all(color: Colors.grey),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(width: 15),
              Obx(() =>
                  IconButton(
                    icon: Icon(
                      favorite.value ? Icons.favorite : Icons.favorite_border,
                      color: favorite.value ? Colors.red : Colors.grey,
                    ),
                    onPressed: () => homeViewController.toggleFavorite(index),
                  )),
              Spacer(),
            ],
          ),
          Image.asset(
            order['image'],
            height: 90,
            width: 130,
            errorBuilder: (context, error, stackTrace) =>
                Container(
                  height: 150,
                  color: Colors.grey[300],
                  child: Center(child: Icon(Icons.broken_image)),
                ),
          ),
          Text(
            order['name'],
            style: TextStyle(fontSize: 16),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$${order['price'].toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                Icon(Icons.star, color: Colors.yellow, size: 25),
              ],
            ),
          ),
          Obx(() =>
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  quantityButton(
                    icon: Icons.remove,
                    onPressed: () =>
                        homeViewController.decrementQuantity(index),
                  ),
                  SizedBox(width: 15),
                  Text(
                    quantity.value.toString(),
                    style: TextStyle(
                      fontSize: 16,
                      color: Color.fromRGBO(204, 227, 146, 1),
                    ),
                  ),
                  SizedBox(width: 18),
                  quantityButton(
                    icon: Icons.add_rounded,
                    onPressed: () =>
                        homeViewController.incrementQuantity(index),
                  ),
                ],
              )),
        ],
      ),
    );
  }

  Widget quantityButton(
      {required IconData icon, required VoidCallback onPressed}) {
    return Container(
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color.fromRGBO(204, 227, 146, 1),
      ),
      child: IconButton(
        icon: Icon(icon),
        color: Colors.white,
        onPressed: onPressed,
      ),
    );
  }

  Widget payButton(BuildContext context, Size screenSize) {
    final cartViewController = Get.find<CartViewController>();
    final homeViewController = Get.find<HomeViewController>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: SizedBox(
        width: screenSize.width,
        height: screenSize.height * 0.06,
        child: ElevatedButton(
          onPressed: () {
            bool hasQuantity = homeViewController.orders.any((order) {
              return (order['quantity'] as RxInt).value > 0;
            });
            if (!hasQuantity) {
              Get.snackbar(
                "Quantity Missing",
                "Please enter the quantity before proceeding.",
                snackPosition: SnackPosition.TOP,
                backgroundColor: Colors.green[100],
                colorText: Colors.black,
                margin: EdgeInsets.all(10),
                duration: Duration(seconds: 3),
                borderRadius: 8,
                boxShadows: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              );
            } else {
              cartViewController.cartOrder.value = homeViewController.orders
                  .where((order) => (order['quantity'] as RxInt).value > 0)
                  .map((order) => {
                'image': order['image'],
                'name': order['name'],
                'price': order['price'],
                'quantity': (order['quantity'] as RxInt).value,
                'favorite': (order['favorite'] as RxBool).value,
              })
                  .toList();
              Get.to(() => CartViewScreen());
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromRGBO(204, 227, 146, 1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            "Proceed To Pour & Pay",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

