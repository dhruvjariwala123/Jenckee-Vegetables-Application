import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/order_model.dart';
import '../model/order_schedule_model.dart';

class OrderDataSource {
  final FirebaseFirestore firestore;

  OrderDataSource({required this.firestore});

  Future<OrderScheduleModel?> getOrderSchedule(DateTime date) async {
    // Format the date to match the format used in the 'order_date' field
    final formattedDate = "${date.day}-${date.month}-${date.year}";
    print(formattedDate);
    try {
      // Query the collection to find a document with the matching 'order_date'
      final querySnapshot = await firestore
          .collection('order_schedule')
          .where('order_date', isEqualTo: formattedDate)
          .limit(1) // We expect only one document
          .get();
      print(querySnapshot.docs.first.data());
      if (querySnapshot.docs.isNotEmpty) {
        final data = querySnapshot.docs.first.data();
        return OrderScheduleModel.fromJson(data);
      } else {
        return null; // No matching document found
      }
    } catch (e) {
      // Handle potential Firestore exceptions
      print("Error fetching order schedule: $e");
      return null;
    }
  }

  Future<void> placeOrder(OrderModel orderModel) async {
    try {
      await firestore.collection('orders').add(orderModel.toJson());
    } catch (e) {
      throw Exception('Failed to place order: $e');
    }
  }
}
