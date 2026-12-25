import 'package:flutter/foundation.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/control/authors_controller.dart';
import 'package:library_management/control/librarian/add_book_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/library/add_book/widget/add_book_date_button.dart';
import 'package:library_management/view/library/add_book/widget/select_author_dropdown.dart';
import 'package:library_management/view/widget/general/general_app_actions_button.dart';
import 'package:library_management/view/widget/general/secondary_appbar.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../../util/motion/motion.dart';
import '../../../util/motion/pressable.dart';
import '../../../util/motion/reveal.dart';
import '../../../util/motion/smooth_switcher.dart';
import '../../../util/theme/app_palette.dart';
import '../home_screen/widget/statistics/statistics_item.dart';
import 'widget/add_book_field.dart';

/// Form to add a new book to the librarian's library.
class LibrarianAddBookScreen extends StatelessWidget {
  const LibrarianAddBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // The form owns its controller (a fresh form each time it opens) and
    // starts loading the authors while the librarian fills in the title.
    return GetBuilder<AddBookController>(
      init: AddBookController(),
      tag: kAddBookControllerTag,
      builder: (_) => GetBuilder<AuthorsController>(
        init: AuthorsController(),
        tag: kAuthorsControllerTag,
        builder: (_) => const _AddBookPage(),
      ),
    );
  }
}

class _AddBookPage extends StatelessWidget {
  const _AddBookPage();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: SecondaryAppBar(
                    title: locale.tr('add_new_book'),
                    subtitle: locale.tr('add_book_subtitle'),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Reveal(index: 1, child: _CoverPicker()),
                          const SizedBox(height: 22),
                          const _FormSection(
                            index: 2,
                            label: 'section_title_author',
                            icon: Icons.menu_book_rounded,
                            children: [
                              AddBookField(type: AddBookFieldType.name),
                              AddBookField(type: AddBookFieldType.nameAr),
                              SelectAuthorDropDown(),
                              AddBookDateButton(),
                            ],
                          ),
                          const _FormSection(
                            index: 3,
                            label: 'section_description',
                            icon: Icons.notes_rounded,
                            children: [
                              AddBookField(
                                type: AddBookFieldType.description,
                                height: 120,
                              ),
                              AddBookField(
                                type: AddBookFieldType.descriptionAr,
                                height: 120,
                              ),
                            ],
                          ),
                          _FormSection(
                            index: 4,
                            label: 'section_prices_copies',
                            icon: Icons.sell_outlined,
                            hint: locale.tr(
                              'prices_hint',
                              namedArgs: {'unit': librarianCurrencyUnit()},
                            ),
                            children: const [
                              AddBookField(type: AddBookFieldType.buyPrice),
                              AddBookField(type: AddBookFieldType.borrowPrice),
                              AddBookField(type: AddBookFieldType.ePrice),
                              AddBookField(type: AddBookFieldType.copiesCount),
                            ],
                          ),
                          const _FormSection(
                            index: 5,
                            label: 'section_file',
                            icon: Icons.picture_as_pdf_outlined,
                            children: [_PdfPicker()],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              _SubmitBar(color: p.paper),
            ],
          ),
        ),
      ),
    );
  }
}

/// Card that groups related fields under a small label.
class _FormSection extends StatelessWidget {
  const _FormSection({
    required this.index,
    required this.label,
    required this.icon,
    required this.children,
    this.hint,
  });

  final int index;

  /// locale key of the section label
  final String label;
  final IconData icon;
  final List<Widget> children;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Reveal(
      index: index,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: LibrarianCard(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 4, bottom: 14),
                child: Row(
                  children: [
                    Icon(icon, size: 16, color: p.accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        locale.tr(label),
                        style: context.text.labelMedium?.copyWith(
                          color: p.inkSoft,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) const SizedBox(height: 12),
                children[i],
              ],
              if (hint != null) ...[
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4),
                  child: Text(hint!, style: context.text.bodySmall),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Large dashed tile for the cover. Once a picture is picked it shows the
/// cover itself, fading in, with a small "change" pill.
class _CoverPicker extends StatelessWidget {
  const _CoverPicker();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<AddBookController>(
      init: AddBookController(),
      tag: kAddBookControllerTag,
      builder: (controller) {
        final file = controller.bookCoverFile;
        return Pressable(
          onTap: () => controller.pickFile(),
          scale: 0.98,
          child: CustomPaint(
            painter: _DashedBorderPainter(
              color: file == null ? p.inkFaint.withValues(alpha: 0.7) : p.line,
              radius: 26,
            ),
            child: Container(
              height: 220,
              decoration: BoxDecoration(
                color: p.surface.withValues(alpha: p.isDark ? 0.5 : 0.7),
                borderRadius: BorderRadius.circular(26),
              ),
              child: SmoothSwitcher(
                alignment: Alignment.center,
                duration: Motion.calm,
                child: file == null
                    ? Column(
                        key: const ValueKey('empty'),
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: p.accentSoft,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.add_photo_alternate_rounded,
                              size: 28,
                              color: p.accent,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            locale.tr('upload_book_cover'),
                            style: context.text.titleSmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            locale.tr('cover_hint'),
                            style: context.text.bodySmall,
                          ),
                        ],
                      )
                    : Row(
                        key: ValueKey(file.path),
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            child: AspectRatio(
                              aspectRatio: 2 / 3,
                              child: Container(
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: p.softShadow,
                                  color: p.surfaceAlt,
                                ),
                                child: kIsWeb
                                    ? Icon(
                                        Icons.image_rounded,
                                        size: 32,
                                        color: p.primary,
                                      )
                                    : Image.file(
                                        file,
                                        fit: BoxFit.cover,
                                        frameBuilder:
                                            (context, child, frame, sync) =>
                                                AnimatedOpacity(
                                                  opacity: sync || frame != null
                                                      ? 1
                                                      : 0,
                                                  duration: Motion.calm,
                                                  curve: Motion.ease,
                                                  child: child,
                                                ),
                                        errorBuilder: (_, _, _) => Icon(
                                          Icons.broken_image_rounded,
                                          color: p.inkFaint,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 18),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.check_circle_rounded,
                                    size: 16,
                                    color: p.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    locale.tr('cover_ready'),
                                    style: context.text.titleSmall,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: p.surfaceAlt,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.swap_horiz_rounded,
                                      size: 15,
                                      color: p.ink,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      locale.tr('change_cover'),
                                      style: context.text.labelMedium?.copyWith(
                                        color: p.ink,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Tile for the PDF of the e-book.
class _PdfPicker extends StatelessWidget {
  const _PdfPicker();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<AddBookController>(
      init: AddBookController(),
      tag: kAddBookControllerTag,
      builder: (controller) {
        final file = controller.bookPdfFile;
        final name = file?.path.split(RegExp(r'[\\/]')).last;
        return Pressable(
          onTap: () => controller.pickFile(pickPdf: true),
          scale: 0.98,
          child: CustomPaint(
            painter: _DashedBorderPainter(
              color: file == null
                  ? p.inkFaint.withValues(alpha: 0.7)
                  : p.primary.withValues(alpha: 0.5),
              radius: 18,
            ),
            child: AnimatedContainer(
              duration: Motion.standard,
              curve: Motion.ease,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: file == null
                    ? p.paper
                    : p.primarySoft.withValues(alpha: p.isDark ? 0.8 : 0.5),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: Motion.standard,
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: file == null ? p.roseSoft : p.primary,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      file == null
                          ? Icons.upload_file_rounded
                          : Icons.picture_as_pdf_rounded,
                      color: file == null ? p.rose : p.onPrimary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: SmoothSwitcher(
                      alignment: AlignmentDirectional.centerStart.resolve(
                        Directionality.of(context),
                      ),
                      shift: 6,
                      child: Column(
                        key: ValueKey(name),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            name ?? locale.tr('upload_book_file'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.titleSmall,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            locale.tr(
                              file == null ? 'pdf_hint' : 'pdf_ready_hint',
                            ),
                            maxLines: 2,
                            style: context.text.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    file == null ? Icons.add_rounded : Icons.swap_horiz_rounded,
                    color: file == null ? p.inkSoft : p.primary,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Bottom bar that stays above the keyboard with the main button.
class _SubmitBar extends StatelessWidget {
  const _SubmitBar({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: 0), color, color],
          stops: const [0, 0.35, 1],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, 14, 24, bottom > 0 ? bottom : 16),
        child: GetBuilder<AddBookController>(
          init: AddBookController(),
          tag: kAddBookControllerTag,
          builder: (controller) => GeneralAppActionsButton(
            width: double.infinity,
            title: locale.tr('add_to_library'),
            icon: Icons.library_add_rounded,
            loading: controller.loadingData,
            onTap: () {
              FocusManager.instance.primaryFocus?.unfocus();
              controller.uploadBook();
            },
          ),
        ),
      ),
    );
  }
}

/// Rounded rectangle drawn with soft dashes (no package needed).
class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;
  static const double _dash = 7;
  static const double _gap = 6;
  static const double _stroke = 1.4;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(
      _stroke / 2,
      _stroke / 2,
      size.width - _stroke,
      size.height - _stroke,
    );
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.round;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = (distance + _dash).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += _dash + _gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter old) =>
      old.color != color || old.radius != radius;
}
