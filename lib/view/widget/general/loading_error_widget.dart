import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../../util/motion/reveal.dart';
import '../../../util/theme/app_palette.dart';
import 'general_app_actions_button.dart';

/// Error state with a retry button.
class LoadingErrorWidget extends StatelessWidget {
  const LoadingErrorWidget({super.key, this.message, required this.onTap});

  final String? message;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Center(
      child: Reveal(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: p.roseSoft,
                ),
                child: Icon(Icons.cloud_off_rounded, size: 34, color: p.rose),
              ),
              const SizedBox(height: 16),
              Text(
                message ?? locale.tr('default_error_message'),
                textAlign: TextAlign.center,
                style: context.text.bodyMedium?.copyWith(color: p.inkSoft),
              ),
              const SizedBox(height: 16),
              GeneralAppActionsButton(
                title: locale.tr('retry'),
                onTap: onTap,
                compact: true,
                isOutLine: true,
                icon: Icons.refresh_rounded,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
