import '../model/order_model.dart';
import '../services/firebase_service.dart';

class OrderController {
  final FirebaseService _firebaseService = FirebaseService();

  Future<void> placeOrder(OrderModel order) async {
    await _firebaseService.createOrder(order);
  }
}
