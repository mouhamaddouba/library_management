import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import '../../control/global/locartion_controller.dart';
import '../constants/const_controller_tags.dart';

Future<Position> getLocation() async {
  final LocationController locationController = Get.put(
    LocationController(),
    tag: kLocationControllerTag,
  );
  Position position = await locationController.getUserLocation();
  return position;
}
