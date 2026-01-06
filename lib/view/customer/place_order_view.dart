import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:map_integration/view/admin/admin_orders_view.dart';

import '../../controller/order_controller.dart';
import '../../model/order_model.dart';
import 'map_select_view.dart';

class PlaceOrderView extends StatefulWidget {
  const PlaceOrderView({super.key});

  @override
  State<PlaceOrderView> createState() => _PlaceOrderViewState();
}

class _PlaceOrderViewState extends State<PlaceOrderView> {
  LatLng? deliveryLocation;
  final OrderController controller = OrderController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Place Order")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text("Select Delivery Location"),
              onPressed: () async {
                final LatLng? result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MapSelectView()),
                );

                if (result != null) {
                  setState(() {
                    deliveryLocation = result;
                  });
                }
              },
            ),

            const SizedBox(height: 20),

            if (deliveryLocation != null)
              Text(
                "Lat: ${deliveryLocation!.latitude}\nLng: ${deliveryLocation!.longitude}",
                textAlign: TextAlign.center,
              ),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text("Place Order"),
              onPressed: deliveryLocation == null
                  ? null
                  : () async {
                      final order = OrderModel(
                        productName: "Sample Product",
                        amount: 299,
                        latitude: deliveryLocation!.latitude,
                        longitude: deliveryLocation!.longitude,
                      );

                      await controller.placeOrder(order);

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(const SnackBar(content: Text("Order Placed Successfully")));
                    },
            ),

            const SizedBox(height: 40),

            OutlinedButton.icon(
              icon: const Icon(Icons.admin_panel_settings),
              label: const Text("Go to Admin Page"),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => AdminOrdersView()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
