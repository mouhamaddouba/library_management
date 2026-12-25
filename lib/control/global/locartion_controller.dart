import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../../util/constants/const_controller_tags.dart';
import '../map_controller.dart';

class LocationController extends GetxController {
  /// Determine the current position of the device.
  ///
  /// When the location services are not enabled or permissions
  /// are denied the `Future` will return an error.
  Future<Position> getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      /// Location services are not enabled
      /// throws an error must be handled
      Fluttertoast.showToast(
          msg: locale.tr('location_disabled'),
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Theme.of(Get.context!).colorScheme.secondary,
          textColor: Colors.white,
          fontSize: 16.0);
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        /// Permissions are denied, next time you could try
        /// requesting permissions again (this is also where
        /// Android's shouldShowRequestPermissionRationale
        /// returned true. According to Android guidelines
        /// your App should show an explanatory UI now.
        Fluttertoast.showToast(
            msg: locale.tr('location_permission_reason'),
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Theme.of(Get.context!).colorScheme.secondary,
            textColor: Colors.white,
            fontSize: 16.0);

        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      /// Permissions are denied forever, handle appropriately.
      Fluttertoast.showToast(
          msg: locale.tr('location_permission_reason'),
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Theme.of(Get.context!).colorScheme.secondary,
          textColor: Colors.white,
          fontSize: 16.0);
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    /// When we reach here, permissions are granted
    if (Get.isRegistered<MapController>(tag: kMapControllerTag)) {
      final MapController mapController = Get.find(
        tag: kMapControllerTag,
      );
      mapController.isMyLocationEnabled = true;
      mapController.update();
    }

    return await Geolocator.getCurrentPosition();
  }
}
