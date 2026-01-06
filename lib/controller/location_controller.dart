import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../services/location_service.dart';

class LocationController {
  final LocationService _service = LocationService();

  Future<LatLng> getInitialPosition() async {
    final position = await _service.getCurrentLocationOnce();
    return LatLng(position!.latitude, position.longitude);
  }
}
