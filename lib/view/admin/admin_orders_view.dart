import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../services/firebase_service.dart';

class AdminOrdersView extends StatelessWidget {
  AdminOrdersView({super.key});

  final FirebaseService service = FirebaseService();

  // static const LatLng adminStartLocation = LatLng(12.918672, 77.623432);
  static const LatLng adminStartLocation = LatLng(12.912146, 77.624534);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Orders")),
      body: StreamBuilder<QuerySnapshot>(
        stream: service.getOrders(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final orders = snapshot.data!.docs;

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final data = orders[index];

              final double lat = data['latitude'];
              final double lng = data['longitude'];
              final LatLng customerLocation = LatLng(lat, lng);

              return Card(
                margin: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    SizedBox(
                      height: 200,
                      child: GoogleMap(
                        initialCameraPosition: const CameraPosition(
                          target: adminStartLocation,
                          zoom: 12,
                        ),
                        markers: {
                          Marker(
                            markerId: MarkerId("admin_start"),
                            position: adminStartLocation,
                            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
                            infoWindow: InfoWindow(title: "Admin Start"),
                          ),

                          Marker(
                            markerId: MarkerId("customer_$index"),
                            position: customerLocation,
                            infoWindow: const InfoWindow(title: "Customer Delivery"),
                          ),
                        },
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.directions),
                        label: const Text("Directions"),
                        onPressed: () async {
                          final Uri googleMapsUrl = Uri.parse(
                            "https://www.google.com/maps/dir/"
                            "?api=1"
                            "&origin=${adminStartLocation.latitude},${adminStartLocation.longitude}"
                            "&destination=$lat,$lng"
                            "&travelmode=driving",
                          );

                          if (await canLaunchUrl(googleMapsUrl)) {
                            await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
