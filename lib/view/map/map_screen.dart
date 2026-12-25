import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:library_management/control/map_controller.dart';
import 'package:library_management/view/map/widget/map_screen_header.dart';
import '../../util/constants/const_controller_tags.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController mapController = Get.put(
    MapController(),
    tag: kMapControllerTag,
  );

  @override
  Widget build(BuildContext context) {
    LatLng initialPosition = const LatLng(0, 0);
    bool dataNotNull = mapController.librariesController.libraries != null;
    if (dataNotNull) {
      if (mapController.librariesController.libraries!.data.isNotEmpty) {
        initialPosition = LatLng(
          mapController.librariesController.libraries!.data[0].lat,
          mapController.librariesController.libraries!.data[0].lng,
        );
      }
    }
    return Material(
      child: Stack(
        children: [
          GetBuilder<MapController>(
              init: mapController,
              tag: kMapControllerTag,
              builder: (controller) {
                return GoogleMap(
                  mapType: MapType.normal,
                  initialCameraPosition:
                      CameraPosition(target: initialPosition),
                  markers: controller.markers,
                  onMapCreated: (GoogleMapController googleMapController) {
                    controller.mapCompleter.complete(googleMapController);
                  },
                  myLocationEnabled: controller.isMyLocationEnabled,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  mapToolbarEnabled: false,
                );
              }),
          SizedBox(
            height: 180.h,
            child: const MapScreenHeader(),
          ),
        ],
      ),
    );
  }
}
