import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:image/image.dart' as images;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:library_management/util/constants/const_locales.dart';
import 'constants/const_assets.dart';
import 'package:get/get.dart';

class MarkersManager {
  late int _imageWidth;
  late int _imageHeight;
  late ui.Image _normalMarkerIcon;

  initMarkers() async {
    await loadCanvasImage();
  }

  loadCanvasImage() async {
    late String iconAssetPath;

    /// change color of image

    iconAssetPath = kOtherLibMarkerImage;

    /// load the icon from assets
    ByteData byteData = await rootBundle.load(iconAssetPath);

    /// resize the image icon
    Uint8List imageData = Uint8List.view(byteData.buffer);
    images.Image markerImageIcon = images.decodePng(imageData)!;
    images.Image resizedImage = images.copyResize(
      markerImageIcon,
      width: (markerImageIcon.width * 0.5).floor(),
      height: (markerImageIcon.height * 0.5).floor(),
    );

    /// save image dimensions
    _imageWidth = resizedImage.width;
    _imageHeight = resizedImage.height;

    Uint8List resized2Data = Uint8List.fromList(images.encodePng(resizedImage));

    final Completer<ui.Image> completer = Completer();

    /// convert image format to UI image
    ui.decodeImageFromList(Uint8List.view(resized2Data.buffer), (ui.Image img) {
      return completer.complete(img);
    });

    ui.Image finalIcon = await completer.future;
    _normalMarkerIcon = finalIcon;
  }

  Future<BitmapDescriptor> getBitmapMarker({
    required String markerTitle,
  }) async {
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint1 = Paint();

    late ui.Image usedMarkerIcon = _normalMarkerIcon;

    /// draw the image on canvas
    canvas.drawImage(usedMarkerIcon, const Offset(0, 0), paint1);

    /// draw library name
    TextPainter painter = TextPainter(
        textDirection: Get.locale == kArabicLocale
            ? TextDirection.rtl
            : TextDirection.ltr);
    painter.text = TextSpan(
      text: markerTitle,
      style: TextStyle(
        fontSize: _imageWidth * 0.15,
        color: Colors.black,
        fontWeight: FontWeight.bold,
        overflow: TextOverflow.clip,
      ),
    );
    painter.maxLines = 1;
    painter.layout(maxWidth: _imageWidth * 1);
    painter.paint(canvas, Offset(30, _imageHeight * 0.85));

    /// final format changes to map icon
    final img = await pictureRecorder
        .endRecording()
        .toImage((_imageWidth * 1.1).floor(), (_imageHeight * 1.1).floor());
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }
}
