class OrderModel {
  final String productName;
  final double amount;
  final double latitude;
  final double longitude;

  OrderModel({
    required this.productName,
    required this.amount,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toMap() {
    return {
      "productName": productName,
      "amount": amount,
      "latitude": latitude,
      "longitude": longitude,
      "createdAt": DateTime.now(),
    };
  }
}
