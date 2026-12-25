import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:library_management/model/libraries_model.dart';
import 'package:library_management/util/make_marker.dart';
import 'package:library_management/view/widget/general/book_image_widget.dart';
import 'package:library_management/view/widget/general/secondary_appbar.dart';

class LibraryDetailsScreen extends StatefulWidget {
  const LibraryDetailsScreen({
    Key? key,
    required this.library,
  }) : super(key: key);

  final SingleLibrary library;

  @override
  State<LibraryDetailsScreen> createState() => _LibraryDetailsScreenState();
}

class _LibraryDetailsScreenState extends State<LibraryDetailsScreen> {
  Set<Marker> markers = {};
  late LatLng libraryPosition;

  Future<void> getMarker() async {
    MarkersManager markersManager = MarkersManager();
    await markersManager.initMarkers();
    BitmapDescriptor markerIcon =
        await markersManager.getBitmapMarker(markerTitle: widget.library.name);
    markers.clear();
    Marker libraryMarker = Marker(
        markerId: MarkerId(widget.library.id),
        icon: markerIcon,
        position: libraryPosition);
    markers.add(libraryMarker);
    setState(() {});
  }

  @override
  void initState() {
    libraryPosition = LatLng(widget.library.lat, widget.library.lng);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getMarker();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: SafeArea(
          child: SecondaryAppBar(
            title: widget.library.name,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    widget.library.description,
                    style: Theme.of(context).textTheme.caption,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 15.h,
                    ),
                    child: Container(
                      height: MediaQuery.of(context).orientation ==
                              Orientation.portrait
                          ? 139.h
                          : 139,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      child: GoogleMap(
                        liteModeEnabled: true,
                        initialCameraPosition: CameraPosition(
                          target: LatLng(libraryPosition.latitude + 0.008,
                              libraryPosition.longitude + 0.005),
                          zoom: 12,
                        ),
                        markers: markers,
                      ),
                    ),
                  ),
                  GridView.builder(
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisExtent: MediaQuery.of(context).orientation ==
                                Orientation.portrait
                            ? 152.h
                            : 152,
                      ),
                      itemCount: widget.library.books.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Hero(
                            tag: widget.library.id +
                                widget.library.books[index].id,
                            child: BookImageWidget(
                                url: widget.library.books[index].cover),
                          ),
                        );
                      })
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
