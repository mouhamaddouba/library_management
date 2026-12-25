import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:library_management/util/ui/material.dart';
import '../../../util/theme/app_palette.dart';
import 'cover_art.dart';

/// Book cover.
///
/// Network covers load with a soft fade. `cover://` addresses (used by the
/// demo server) and broken links are drawn as illustrated covers, so a
/// book never shows an empty box. Covers picked on the device (a file path)
/// are shown from the file.
class BookImageWidget extends StatelessWidget {
  const BookImageWidget({
    super.key,
    required this.url,
    this.title = '',
    this.author = '',
    this.radius = 10,
    this.showText = true,
    this.elevated = false,
  });

  final String url;
  final String title;
  final String author;
  final double radius;
  final bool showText;
  final bool elevated;

  bool get _isFile => url.startsWith('/') || url.startsWith('file://');

  @override
  Widget build(BuildContext context) {
    final fallback = CoverArt(
      spec: parseCoverSpec(url, title.isEmpty ? url : title),
      title: title,
      subtitle: author,
      showText: showText,
    );

    Widget image;
    if (url.startsWith('http')) {
      image = CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        fadeInDuration: const Duration(milliseconds: 420),
        fadeInCurve: Curves.easeOutCubic,
        placeholder: (_, _) => ColoredBox(color: context.palette.surfaceAlt),
        errorWidget: (_, _, _) => fallback,
      );
    } else if (_isFile && !kIsWeb) {
      image = Image.file(
        File(url.replaceFirst('file://', '')),
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      );
    } else {
      image = fallback;
    }

    return AspectRatio(
      aspectRatio: 2 / 3,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          boxShadow: elevated ? context.palette.softShadow : null,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: image,
        ),
      ),
    );
  }
}
