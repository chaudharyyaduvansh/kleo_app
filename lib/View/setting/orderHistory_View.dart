import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Controller/settingController/orderHistory_View_Controller.dart';

class OrderHistoryViewScreen extends StatelessWidget {
  final OrderHistoryViewController controller = Get.put(OrderHistoryViewController());

  final TextEditingController filterController = TextEditingController();
  final RxString selectedFilter = 'Machine Id'.obs;

  final List<String> filterOptions = [
    'Machine Id',
    'Order Id',
    'Payment Status',
    'Total Price',
    'Total Value',
  ];

  OrderHistoryViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(204, 227, 146, 1),
        title: text(context),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            filterText(context),
            SizedBox(height: 15),
            filterRow(context),
            SizedBox(height: 20),
            headerRow(context),
            SizedBox(height: 10),
            Expanded(child: orderListView(context)),
            SizedBox(height: 10),
            orderProgressButton(context),
          ],
        ),
      ),
    );
  }
  Widget text(BuildContext context){
    return Text(
      "Order History",
      style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
    );
  }
  Widget filterText(BuildContext context){
    return Text(
      "Filter By",
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
    );
  }

  Widget filterRow(BuildContext context) {
    return Row(
      children: [
        Flexible(
          flex: 5,
          child: Obx(() => DropdownButtonFormField<String>(
            value: selectedFilter.value,
            items: filterOptions.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (newValue) {
              selectedFilter.value = newValue!;
              controller.filterOrders(selectedFilter.value, filterController.text);
            },
            decoration:  InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Select filter',
              // contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 14),
            ),
          )
          ),
        ),
        SizedBox(width: 10),
        Flexible(
          flex: 5,
          child: TextField(
            controller: filterController,
            onChanged: (text) {
              controller.filterOrders(selectedFilter.value, text);
            },
            decoration:  InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Enter value',
              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 14),
            ),
          ),
        ),
      ],
    );
  }

  Widget headerRow(BuildContext context) {
    return Container(
      height: 50,
      padding: EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children:[
          Expanded(
            child: Text(
              "Machine Id",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              "Order Id",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              "Payment Status",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              "Total Price",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              "Total Value",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget orderListView(BuildContext context) {
    return Obx(() {
      if (controller.filteredOrders.isEmpty) {
        return Center(
          child: Text(
            'No orders found.',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        );
      }

      return ListView.builder(
        itemCount: controller.filteredOrders.length,
        itemBuilder: (context, index) {
          final order = controller.filteredOrders[index];
          return orderItem(order);
        },
      );
    });
  }

  Widget orderItem(Map<String, String> order) {
    return Container(
      height: 60,
      padding: EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: Text(
              order['Machine Id'] ?? '',
              style: TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              order['Order Id'] ?? '',
              style: TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              order['Payment Status'] ?? '',
              style: TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              order['Total Price'] ?? '',
              style: TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              order['Total Value'] ?? '',
              style: TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }


  Widget orderProgressButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor:Color.fromRGBO(204, 227, 146, 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child:Text(
          "Filter",
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }
}
