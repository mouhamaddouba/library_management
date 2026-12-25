import 'package:easy_localization/easy_localization.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import '../../view/widget/general/app_sheet.dart';
import '../constants/const_locales.dart';
import '../motion/motion.dart';
import '../motion/pressable.dart';
import '../theme/app_palette.dart';

/// Language picker. Opens as a sheet; the choice applies at once.
Future selectLangDialog() {
  return showAppSheet(
    builder: (sheetContext) {
      final current = Get.locale ?? kEnglishLocale;
      const options = [
        (kArabicLocale, 'العربية', 'Arabic'),
        (kEnglishLocale, 'English', 'English'),
        (kGermanLocale, 'Deutsch', 'German'),
      ];
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SheetTitle(tr('select_language')),
          for (final option in options)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: _LanguageTile(
                title: option.$2,
                subtitle: option.$3,
                selected: current.languageCode == option.$1.languageCode,
                onTap: () async {
                  final context = Get.context!;
                  Navigator.of(sheetContext).pop();
                  await Future.delayed(Motion.standard);
                  if (!context.mounted) return;
                  await context.setLocale(option.$1);
                  Get.updateLocale(option.$1);
                },
              ),
            ),
          const SizedBox(height: 12),
        ],
      );
    },
  );
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Motion.standard,
        curve: Motion.ease,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: selected ? p.primarySoft : p.paper,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? p.primary : p.line),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.text.titleMedium),
                  Text(subtitle, style: context.text.bodySmall),
                ],
              ),
            ),
            AnimatedScale(
              scale: selected ? 1 : 0,
              duration: Motion.calm,
              curve: Motion.spring,
              child: Icon(Icons.check_circle_rounded, color: p.primary),
            ),
          ],
        ),
      ),
    );
  }
}
