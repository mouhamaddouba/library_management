import 'dart:ui' as ui;
import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:library_management/util/constants/const_locales.dart';
import 'constants/const_colors.dart';
import 'theme/app_theme.dart';

/// Draws map markers in the app's style: a rounded paper label with the
/// library name (or a price) and a small pin underneath.
class MarkersManager {
  Future<void> initMarkers() async {}

  Future<BitmapDescriptor> getBitmapMarker({
    required String markerTitle,
    bool highlighted = false,
  }) async {
    const scale = 3.0;
    final painter = TextPainter(
      textDirection: Get.locale == kArabicLocale
          ? TextDirection.rtl
          : TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
      text: TextSpan(
        text: markerTitle,
        style: TextStyle(
          fontFamily: kBodyFont,
          fontSize: 13 * scale,
          fontWeight: FontWeight.w700,
          color: highlighted ? kSurfaceColor : kInkColor,
        ),
      ),
    )..layout(maxWidth: 170 * scale);

    final padH = 14 * scale;
    final padV = 9 * scale;
    final labelW = painter.width + padH * 2 + 14 * scale;
    final labelH = painter.height + padV * 2;
    final pin = 10 * scale;
    final shadow = 6 * scale;
    final width = labelW + shadow * 2;
    final height = labelH + pin + shadow * 2;

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(shadow, shadow, labelW, labelH),
      Radius.circular(labelH / 2),
    );
    canvas.drawRRect(
      body.shift(Offset(0, 2 * scale)),
      Paint()
        ..color = const Color(0x332B1E10)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4 * scale),
    );
    final fill = Paint()
      ..color = highlighted ? kLibraryGreenColor : kSurfaceColor;
    canvas.drawRRect(body, fill);
    final tip = Path()
      ..moveTo(width / 2 - pin * 0.7, shadow + labelH - 1)
      ..lineTo(width / 2, shadow + labelH + pin)
      ..lineTo(width / 2 + pin * 0.7, shadow + labelH - 1)
      ..close();
    canvas.drawPath(tip, fill);
    // brass dot
    canvas.drawCircle(
      Offset(shadow + padH + 3 * scale, shadow + labelH / 2),
      4 * scale,
      Paint()..color = kBrassColor,
    );
    painter.paint(canvas, Offset(shadow + padH + 14 * scale, shadow + padV));

    final image = await recorder.endRecording().toImage(
      width.ceil(),
      height.ceil(),
    );
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return BitmapDescriptor.bytes(
      data!.buffer.asUint8List(),
      imagePixelRatio: scale,
    );
  }
}
