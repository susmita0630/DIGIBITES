import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:thali_vendor/const/app_const.dart';
import 'package:thali_vendor/controllers/transationController/my_transation_controller.dart';

class TransactionListScreen extends StatelessWidget {
  final transController = Get.put(MyTransationController());

  TransactionListScreen({super.key});

  final pickedDate = DateTime.now().toString().obs;
  _fetchData() async {
    await transController.getTable(pickedDate.value);
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2015, 8),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      pickedDate.value = DateFormat('yyyy-MM-dd').format(picked);
      await transController.getTable(pickedDate.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    _fetchData();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => _selectDate(context), // Call date picker function
          ),
        ],
      ),
      body: Padding(
        padding: pagesPadding,
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Transaction History Of : ${pickedDate.value}',
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: transController.transationData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: const BorderSide(color: ffc532)),
                        title: Text(
                          transController.transationData[index].foodItem,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                            'Quantity: ${transController.transationData[index].quantity}'),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15.0),
                child: Row(
                  children: [
                    const Text(
                      "Grant Total :",
                      style: TextStyle(
                          fontSize: 18,
                          color: ffc532,
                          fontWeight: FontWeight.w700),
                    ),
                    const Spacer(),
                    Text(
                      "Rs. ${transController.totalData}",
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
