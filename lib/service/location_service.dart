import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationService {
  // Check if location permission is granted
  static Future<bool> checkPermission() async {
    final status = await Permission.location.status;
    return status.isGranted;
  }

  // Request location permission
  static Future<bool> requestPermission() async {
    final status = await Permission.location.request();
    return status.isGranted;
  }

  // Get current location
  static Future<Position?> getCurrentLocation() async {
    try {
      // Check if permission is granted
      bool hasPermission = await checkPermission();
      
      // If not, request permission
      if (!hasPermission) {
        hasPermission = await requestPermission();
      }

      // If permission granted, get location
      if (hasPermission) {
        final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.medium,
        );
        return position;
      }
      return null;
    } catch (e) {
      print('Error getting location: $e');
      return null;
    }
  }
}