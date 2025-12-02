import 'package:get/get.dart';

class CartViewController extends GetxController {
  final cartOrder = <Map<String, dynamic>>[].obs;

  double get subtotal => cartOrder.fold(
    0,
        (sum, item) => sum + item['price'] * (item['quantity'] as RxInt).value,
  );

  double get shipping => 0;

  double get total => subtotal + shipping;

  void incrementQuantity(int index) {
    final quantity = cartOrder[index]['quantity'] as RxInt;
    quantity.value++;
  }

  void decrementQuantity(int index) {
    final quantity = cartOrder[index]['quantity'] as RxInt;
    if (quantity.value > 0) {
      quantity.value--;
    }
  }

  void updateQuantity(int index, int newQuantity) {
    if (newQuantity < 0) return;
    final quantity = cartOrder[index]['quantity'] as RxInt;
    quantity.value = newQuantity;
  }

  void removeItem(int index) {
    cartOrder.removeAt(index);
  }
}
