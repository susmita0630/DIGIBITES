import '../BookedTable/booked_table_model.dart';
import '../orderModel/user_order_model.dart';

class TableOrderData {
  final int id;
  final String username;
  final int tableId;
  final String customerUsername;
  final DateTime bookingTime;
  final int quantity;
  final DateTime orderTime;

  TableOrderData({
    required this.id,
    required this.username,
    required this.tableId,
    required this.customerUsername,
    required this.bookingTime,
    required this.quantity,
    required this.orderTime,
  });

  factory TableOrderData.fromBookedTableModel(BookedTableModel model) {
    return TableOrderData(
      id: model.id,
      username: model.rUsername,
      tableId: model.tId,
      customerUsername: model.cUsername,
      bookingTime: model.bTime,
      quantity:
          0, // Set to default value, as it's not available in BookedTableModel
      orderTime: DateTime
          .now(), // Set to default value, as it's not available in BookedTableModel
    );
  }

  factory TableOrderData.fromCustomerOrderModel(CustomerOrderModel model) {
    return TableOrderData(
      id: model.id,
      username: model.rUsername,
      tableId: model.bId,
      customerUsername:
          "", // Set to default value, as it's not available in CustomerOrderModel
      bookingTime: DateTime
          .now(), // Set to default value, as it's not available in CustomerOrderModel
      quantity: model.quantity,
      orderTime: model.oTime,
    );
  }
}
