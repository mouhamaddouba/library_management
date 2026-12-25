import 'package:cached_network_image/cached_network_image.dart';
import 'package:library_management/util/ui/material.dart';
import '../../../util/theme/app_theme.dart';
import 'cover_art.dart';

/// Round portrait of an author or reader.
///
/// `avatar://` addresses (demo server) and missing pictures become a
/// typographic portrait: initials set in the book serif on a soft
/// coloured disc with a fine ring.
class AuthorAvatar extends StatelessWidget {
  const AuthorAvatar({
    super.key,
    required this.url,
    required this.name,
    this.size = 56,
    this.ring = true,
  });

  final String url;
  final String name;
  final double size;
  final bool ring;

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '·';
    final first = parts.first.characters.first;
    final last = parts.length > 1 ? parts.last.characters.first : '';
    return '$first$last'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final seed = RegExp(r'^avatar://(\d+)').firstMatch(url)?.group(1);
    final index = seed != null
        ? int.parse(seed)
        : name.codeUnits.fold<int>(3, (h, c) => (h * 17 + c) & 0xffff);
    final palette = kCoverPalettes[index % kCoverPalettes.length];

    final painted = Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [palette.base, palette.deep],
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        _initials,
        style: TextStyle(
          fontFamily: kDisplayFont,
          fontWeight: FontWeight.w700,
          fontSize: size * 0.36,
          height: 1.1,
          color: palette.ink,
        ),
      ),
    );

    final Widget content = url.startsWith('http')
        ? CachedNetworkImage(
            imageUrl: url,
            fit: BoxFit.cover,
            fadeInDuration: const Duration(milliseconds: 400),
            errorWidget: (_, _, _) => painted,
            placeholder: (_, _) => painted,
          )
        : painted;

    return Container(
      width: size,
      height: size,
      padding: ring ? EdgeInsets.all(size * 0.045) : EdgeInsets.zero,
      decoration: ring
          ? BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: palette.accent.withValues(alpha: 0.7),
                width: size * 0.025,
              ),
            )
          : null,
      child: ClipOval(child: content),
    );
  }
}
