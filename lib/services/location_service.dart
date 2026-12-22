import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<bool> isLocationEnabled() async {
  return await Geolocator.isLocationServiceEnabled();
}
Future<LocationPermission> checkPermission() async {
  return await Geolocator.checkPermission();
}
Future<LocationPermission> requestPermission() async {
  return await Geolocator.requestPermission();
}
Future<void> openAppSettings() async {
  await Geolocator.openAppSettings();
}
Future<Position> getCurrentPosition() async {
  return await Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.high,
    ),
  );
}
Future<Position?> getLocation() async {
  //  التحقق من تشغيل خدمة الموقع
  bool serviceEnabled = await isLocationEnabled();

  if (!serviceEnabled) {
    return null;
  }

  //  التحقق من صلاحية الموقع
  LocationPermission permission = await checkPermission();

  //  طلب الإذن إذا لم يكن ممنوحًا
  if (permission == LocationPermission.denied) {
    permission = await requestPermission();

    if (permission == LocationPermission.denied) {
      return null;
    }
  }

  //  إذا رفض المستخدم الإذن نهائيًا
  if (permission == LocationPermission.deniedForever) {
    await openAppSettings();
    return null;
  }
  if (permission == LocationPermission.unableToDetermine) {
  return null;
}

  //  الحصول على الموقع
  return await getCurrentPosition();
}

}