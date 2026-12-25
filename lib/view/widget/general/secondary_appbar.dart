import 'package:library_management/util/ui/material.dart';
import '../../../util/motion/reveal.dart';
import '../../../util/theme/app_palette.dart';
import 'general_back_button.dart';

/// Header used by inner pages: back button, a serif title and optional
/// actions, followed by the page content.
///
/// Kept with the same name and shape (title + child) as the original app
/// bar, so pages can wrap their body in it the same way.
class SecondaryAppBar extends StatelessWidget {
  const SecondaryAppBar({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.actions = const [],
    this.showBack = true,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final List<Widget> actions;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 4),
          child: Row(
            children: [
              if (showBack) const GeneralBackButton(),
              const Spacer(),
              ...actions,
            ],
          ),
        ),
        Reveal(
          offset: 10,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(24, 14, 24, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.text.headlineMedium),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: context.text.bodyMedium?.copyWith(
                      color: context.palette.inkSoft,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        child,
      ],
    );
  }
}
