import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/order_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createOrder(OrderModel order) async {
    await _firestore.collection("orders").add(order.toMap());
  }

  Stream<QuerySnapshot> getOrders() {
    return _firestore.collection("orders").snapshots();
  }
}
