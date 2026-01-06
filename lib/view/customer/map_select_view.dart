import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../controller/location_controller.dart';

class MapSelectView extends StatefulWidget {
  const MapSelectView({super.key});

  @override
  State<MapSelectView> createState() => _MapSelectViewState();
}

class _MapSelectViewState extends State<MapSelectView> {
  LatLng? selectedLocation;
  final LocationController controller = LocationController();
  GoogleMapController? mapController;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<LatLng>(
      future: controller.getInitialPosition(), // ONE-TIME ONLY
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        return Scaffold(
          appBar: AppBar(title: const Text("Select Delivery Location")),

          body: Stack(
            children: [
              /// 🔹 GOOGLE MAP
              GoogleMap(
                initialCameraPosition: CameraPosition(target: snapshot.data!, zoom: 15),
                onMapCreated: (controller) {
                  mapController = controller;
                },
                onTap: (latLng) {
                  setState(() {
                    selectedLocation = latLng; // MANUAL SELECTION
                  });
                },
                markers: selectedLocation == null
                    ? {}
                    : {Marker(markerId: const MarkerId("selected"), position: selectedLocation!)},
              ),

              /// 🔹 INSTRUCTION CARD
              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      selectedLocation == null
                          ? "Tap on map OR use 'My Location'"
                          : "Location selected. Click CONFIRM",
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          ),

          /// 🔹 ACTION BUTTONS
          floatingActionButton: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// USE MY LOCATION BUTTON
              FloatingActionButton.extended(
                heroTag: "my_location",
                icon: const Icon(Icons.my_location),
                label: const Text("Use My Location"),
                onPressed: () async {
                  final LatLng currentLocation = await controller.getInitialPosition();

                  setState(() {
                    selectedLocation = currentLocation;
                  });

                  // Move camera to current location
                  mapController?.animateCamera(CameraUpdate.newLatLng(currentLocation));
                },
              ),

              const SizedBox(height: 12),

              /// CONFIRM BUTTON
              FloatingActionButton.extended(
                heroTag: "confirm_location",
                icon: const Icon(Icons.check),
                label: const Text("Confirm Location"),
                onPressed: selectedLocation == null
                    ? null
                    : () {
                        Navigator.pop(context, selectedLocation);
                      },
              ),
            ],
          ),
        );
      },
    );
  }
}
