import 'package:get/get.dart';
import 'cart_view_controller.dart';

class HomeViewController extends GetxController {
  final orders = <Map<String, dynamic>>[].obs;

  final CartViewController cartController = Get.put(CartViewController());
  var quantity = 0.obs;

  @override
  @override
  void onInit() {
    super.onInit();
    _loadOrders();
    refreshQuantity();
  }

  void _loadOrders() {
    final items = [
      {
        'image': 'assets/images/kingfisher.png',
        'name': 'KingFisher',
        'price': 10.0,
        'quantity': 0.obs,
        'favorite': false.obs,
      },
      {
        'image': 'assets/images/heineken.jpg',
        'name': 'Heineken',
        'price': 10.0,
        'quantity': 0.obs,
        'favorite': false.obs,
      },
      {
        'image': 'assets/images/brocode.jpg',
        'name': 'Brocode',
        'price': 10.0,
        'quantity': 0.obs,
        'favorite': false.obs,
      },
      {
        'image': 'assets/images/calrs.jpg',
        'name': 'Calrsberg',
        'price': 10.0,
        'quantity': 0.obs,
        'favorite': false.obs,
      },
      {
        'image': 'assets/images/kingfisher.png',
        'name': 'KingFisher',
        'price': 10.0,
        'quantity': 0.obs,
        'favorite': false.obs,
      },
      {
        'image': 'assets/images/heineken.jpg',
        'name': 'Heineken',
        'price': 10.0,
        'quantity': 0.obs,
        'favorite': false.obs,
      },
      {
        'image': 'assets/images/brocode.jpg',
        'name': 'Brocode',
        'price': 10.0,
        'quantity': 0.obs,
        'favorite': false.obs,
      },
      {
        'image': 'assets/images/calrs.jpg',
        'name': 'Calrsberg',
        'price': 10.0,
        'quantity': 0.obs,
        'favorite': false.obs,
      },

    ];

    orders.assignAll(items);
  }

  void toggleFavorite(int index) {
    final RxBool favorite = orders[index]['favorite'];
    favorite.value = !favorite.value;
  }

  void incrementQuantity(int index) {
    final RxInt quantity = orders[index]['quantity'];
    quantity.value++;
  }

  void decrementQuantity(int index) {
    final RxInt quantity = orders[index]['quantity'];
    if (quantity.value > 0) {
      quantity.value--;
    }
  }
  void refreshQuantity() {
    for (var order in orders) {
      (order['quantity'] as RxInt).value = 0;
    }
    quantity.value = 0;
  }

  void addToCart(int index) {
    final item = orders[index];
    final existingIndex = cartController.cartOrder.indexWhere(
          (element) => element['name'] == item['name'],
    );

    if (existingIndex >= 0) {
      cartController.incrementQuantity(existingIndex);
    } else {
      final newItem = {
        'image': item['image'],
        'name': item['name'],
        'price': item['price'],
        'quantity': 1.obs,
        'favorite': item['favorite'],
      };
      cartController.cartOrder.add(newItem);
    }
  }
}
