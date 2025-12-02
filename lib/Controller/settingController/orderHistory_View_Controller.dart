import 'package:get/get.dart';

class OrderHistoryViewController extends GetxController {
  final List<Map<String, String>> allOrders = [
    {
      'Machine Id': "ank00018",
      'Order Id': "202509141957450",
      'Payment Status': "Paid",
      'Total Price': "750.00",
      'Total Value': "568.00",
    },
    {
      'Machine Id': "ank00018",
      'Order Id': "202509132116250",
      'Payment Status': "Paid",
      'Total Price': "1050.00",
      'Total Value': "1136.00",
    },
    {
      'Machine Id': "ank00018",
      'Order Id': "202509122117230",
      'Payment Status': "Paid",
      'Total Price': "1640.00",
      'Total Value': "1704.00",
    },
    {
      'Machine Id': "ank00018",
      'Order Id': "202508211933380",
      'Payment Status': "Paid",
      'Total Price': "640.00",
      'Total Value': "852.00",
    },
  ];

  final RxList<Map<String, String>> filteredOrders = <Map<String, String>>[].obs;

  @override
  void onInit() {
    super.onInit();
    filteredOrders.assignAll(allOrders);
  }

  void filterOrders(String filterBy, String keyword) {
    if (keyword.trim().isEmpty) {
      filteredOrders.assignAll(allOrders);
      return;
    }

    final lowerKeyword = keyword.toLowerCase();

    filteredOrders.assignAll(
      allOrders.where((order) {
        final value = order[filterBy] ?? '';
        return value.toLowerCase().contains(lowerKeyword);
      }).toList(),
    );
  }
}
