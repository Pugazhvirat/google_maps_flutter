import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<Position> getCurrentLocationOnce() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services disabled');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permission denied forever');
    }

    AndroidSettings androidSettings = AndroidSettings(
      accuracy: LocationAccuracy.bestForNavigation, // 🔥 GPS only
      distanceFilter: 0,
      timeLimit: Duration(seconds: 15),
      forceLocationManager: true, // 🔥 VERY IMPORTANT
    );

    return await Geolocator.getCurrentPosition(locationSettings: androidSettings);
  }
}
