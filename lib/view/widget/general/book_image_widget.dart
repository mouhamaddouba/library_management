import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../util/constants/const_assets.dart';
import 'app_loading_indicator.dart';

class BookImageWidget extends StatelessWidget {
  const BookImageWidget({
    Key? key,
    this.fit = BoxFit.fitWidth,
    required this.url,
  }) : super(key: key);
  final BoxFit fit;
  final String url;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(13),
      child: url != ''
          ? CachedNetworkImage(
              imageUrl: url,
              placeholder: (context, url) {
                return const AppLoadingIndicator();
              },
              fit: fit,
            )
          : Image.asset(
              kDeleteBookImage,
              fit: fit,
            ),
    );
  }
}
