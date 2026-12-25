import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:library_management/model/libraries_model.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/screen/library_details_screen.dart';
import '../model/books_model.dart';
import '../util/make_marker.dart';
import '../util/map/maps_support.dart';
import '../util/motion/page_transition.dart';
import '../view/widget/general/price_text.dart';
import '../util/map/get_user_location.dart';
import '../util/map/strings_matcher.dart';
import 'home_screens/libraries_controller.dart';

enum SearchMode { book, library }

class MapController extends GetxController {
  SearchMode searchMode = SearchMode.library;
  Completer<GoogleMapController> mapCompleter = Completer();
  MarkersManager markersManager = MarkersManager();

  final LibrariesController librariesController =
      Get.isRegistered<LibrariesController>(tag: kLibrariesControllerTag)
      ? Get.find(tag: kLibrariesControllerTag)
      : Get.put(LibrariesController(), tag: kLibrariesControllerTag);

  /// libraries (and, in book mode, the matching books) shown under the map
  List<SingleLibrary> visibleLibraries = [];
  List<SingleBook> visibleBooks = [];

  Set<Marker> markers = {};
  bool isMyLocationEnabled = false;
  late TextEditingController searchFieldController;

  void changeSearchMode() {
    if (searchMode == SearchMode.library) {
      searchMode = SearchMode.book;
    } else {
      searchMode = SearchMode.library;
    }
    searchFieldController.clear();
    filterCurrentLibraries();
    update();
  }

  Future<void> initMarkers() async {
    await markersManager.initMarkers();
    setMapMarkers(libraries: librariesController.libraries!.data);
  }

  void filterCurrentLibraries() {
    List<SingleLibrary> matchedLibraries = [];
    List<SingleBook> matchedBooks = [];

    if (searchMode == SearchMode.library) {
      for (var library in librariesController.libraries!.data) {
        if (library.name.toLowerCase().contains(
          searchFieldController.text.toLowerCase(),
        )) {
          matchedLibraries.add(library);
        }
      }
    } else {
      for (var library in librariesController.libraries!.data) {
        if (searchFieldController.text.isEmpty) {
          break;
        }

        for (var book in library.books) {
          if (book.title.toLowerCase().contains(
            searchFieldController.text.toLowerCase(),
          )) {
            matchedBooks.add(book);
            matchedLibraries.add(library);
          }
        }
      }
    }
    if (matchedLibraries.isNotEmpty || matchedBooks.isNotEmpty) {
      if (searchMode == SearchMode.library) {
        setMapMarkers(libraries: matchedLibraries);
      } else {
        setBookMarkers(books: matchedBooks, libraries: matchedLibraries);
      }
    } else {
      markers.clear();
      visibleLibraries = [];
      visibleBooks = [];
      update();
    }
  }

  Future<void> getUserLocation() async {
    try {
      Position position = await getLocation();
      animateCameraToPosition(LatLng(position.latitude, position.longitude));
      SingleLibrary closestLibrary = librariesController.libraries!.data[0];
      for (
        int libIndex = 0;
        libIndex < librariesController.libraries!.data.length;
        libIndex++
      ) {
        double latDifference =
            (librariesController.libraries!.data[libIndex].lat -
                    position.latitude)
                .abs();
        double lonDifference =
            (librariesController.libraries!.data[libIndex].lng -
                    position.longitude)
                .abs();

        double closestLibDifferenceLat =
            (librariesController.libraries!.data[libIndex].lat -
                    position.latitude)
                .abs();
        double closestLibDifferenceLatLon =
            (librariesController.libraries!.data[libIndex].lng -
                    position.longitude)
                .abs();
        if (closestLibDifferenceLat > latDifference &&
            closestLibDifferenceLatLon > lonDifference) {
          closestLibrary = librariesController.libraries!.data[libIndex];
        }
      }
      animateCameraToPosition(LatLng(closestLibrary.lat, closestLibrary.lng));
    } catch (exception) {
      /// couldn't get user location
      animateCameraToPosition(
        LatLng(
          librariesController.libraries!.data[0].lat,
          librariesController.libraries!.data[0].lng,
        ),
      );
      if (kDebugMode) {
        debugPrint('$exception');
      }
    }
  }

  /// animates camera to the matched library name
  /// or user location if he enables location services
  Future<void> animateCameraToPosition(LatLng target) async {
    CameraPosition cameraPosition = CameraPosition(target: target, zoom: 14);
    CameraUpdate cameraUpdate = CameraUpdate.newCameraPosition(cameraPosition);
    if (!liveMapsSupported) return;
    GoogleMapController controller = await mapCompleter.future;
    controller.animateCamera(cameraUpdate);
  }

  /// handles adding markers to [markers] and updates map widget
  Future<void> setBookMarkers({
    required List<SingleBook> books,
    required List<SingleLibrary> libraries,
  }) async {
    markers.clear();
    visibleLibraries = libraries;
    visibleBooks = books;
    update();
    int lowestPriceLibraryIndex = 0;
    for (int i = 0; i < books.length; i++) {
      double currentLowestPrice = books[lowestPriceLibraryIndex].price;
      double comparedBookPrice = books[i].price;
      if (comparedBookPrice < currentLowestPrice) {
        lowestPriceLibraryIndex = i;
      }
    }

    for (int i = 0; i < books.length; i++) {
      double bookPrice = books[i].price;
      markers.add(
        Marker(
          markerId: MarkerId(libraries[i].id),
          position: LatLng(libraries[i].lat, libraries[i].lng),
          icon: await markersManager.getBitmapMarker(
            markerTitle: formatPrice(bookPrice),
            highlighted: i == lowestPriceLibraryIndex,
          ),
          onTap: () =>
              AppNav.to(() => LibraryDetailsScreen(library: libraries[i])),
        ),
      );
    }

    animateCameraToPosition(
      LatLng(
        libraries[lowestPriceLibraryIndex].lat,
        libraries[lowestPriceLibraryIndex].lng,
      ),
    );
    update();
  }

  /// handles adding markers to [markers] and updates map widget
  Future<void> setMapMarkers({required List<SingleLibrary> libraries}) async {
    markers.clear();
    visibleLibraries = libraries;
    visibleBooks = [];
    update();
    int bestMarchingLibraryIndex = 0;
    for (int i = 0; i < libraries.length; i++) {
      String searchWord = searchFieldController.text;
      String currentBestMatch = libraries[bestMarchingLibraryIndex].name;
      String comparedValue = libraries[i].name;

      int currentBestMatchedCharacters = findCommonCharacters(
        searchWord,
        currentBestMatch,
      );
      int comparedValueCharacters = findCommonCharacters(
        comparedValue,
        currentBestMatch,
      );
      if (currentBestMatchedCharacters < comparedValueCharacters) {
        bestMarchingLibraryIndex = i;
      }
    }

    for (int i = 0; i < libraries.length; i++) {
      String libraryName = libraries[i].name;
      List<String> nameWords = libraryName.split(" ");
      if (nameWords.length > 2) {
        libraryName = '${nameWords[0]} ${nameWords[1]}';
      }

      markers.add(
        Marker(
          markerId: MarkerId(libraries[i].id),
          position: LatLng(libraries[i].lat, libraries[i].lng),
          icon: await markersManager.getBitmapMarker(markerTitle: libraryName),
          onTap: () =>
              AppNav.to(() => LibraryDetailsScreen(library: libraries[i])),
        ),
      );
    }

    if (searchFieldController.text.trim().isNotEmpty) {
      animateCameraToPosition(
        LatLng(
          libraries[bestMarchingLibraryIndex].lat,
          libraries[bestMarchingLibraryIndex].lng,
        ),
      );
    }
    update();
  }

  @override
  void onInit() {
    searchFieldController = TextEditingController();
    getUserLocation();
    initMarkers();
    super.onInit();
  }

  @override
  void onClose() {
    searchFieldController.dispose();
    super.onClose();
  }
}
