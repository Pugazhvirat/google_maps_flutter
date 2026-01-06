import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:map_integration/view/customer/place_order_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Commerce App',
      debugShowCheckedModeBanner: false,
      home: const PlaceOrderView(),
    );
  }
}
