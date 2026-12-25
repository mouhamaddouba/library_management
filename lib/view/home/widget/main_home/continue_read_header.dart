import 'dart:convert';
import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_prefs_keys.dart';
import 'package:library_management/view/widget/general/book_image_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../control/all_books_controller.dart';
import '../../../../control/global/user_controller.dart';
import '../../../../control/home_screens/home_screen_controller.dart';
import '../../../../model/books_model.dart';
import '../../../../util/constants/const_controller_tags.dart';
import '../../../../util/motion/motion.dart';
import '../../../../util/motion/page_transition.dart';
import '../../../../util/motion/pressable.dart';
import '../../../../util/motion/reveal.dart';
import '../../../../util/motion/skeleton.dart';
import '../../../../util/motion/smooth_switcher.dart';
import '../../../../util/theme/app_palette.dart';
import '../../../book_details/book_details_screen.dart';
import '../../../pdf_viewer_screen.dart';
import '../../../widget/general/app_linear_loading_indicator.dart';
import '../../../widget/general/author_avatar.dart';
import '../../../widget/general/general_app_actions_button.dart';

/// Top of the reader home: greeting, then either the book being read
/// (with its progress) or a suggestion for today.
class ContinueReadScreenHeader extends StatefulWidget {
  const ContinueReadScreenHeader({super.key});

  @override
  State<ContinueReadScreenHeader> createState() =>
      _ContinueReadScreenHeaderState();
}

class _ContinueReadScreenHeaderState extends State<ContinueReadScreenHeader> {
  final UserController userController = Get.find(tag: kUserControllerTag);
  SingleBook? book;

  Future checkLastSavedBook() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? lastReadBook = preferences.getString(kLastOpenedBookKey);
    if (lastReadBook != null) {
      final saved = SingleBook.fromJson(jsonDecode(lastReadBook));
      saved.readPercentage.value = preferences.getDouble(saved.id) ?? 0;
      saved.isOwned?.value = true;
      if (mounted) setState(() => book = saved);
    }
  }

  @override
  void initState() {
    checkLastSavedBook();
    super.initState();
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return locale.tr('good_morning');
    if (hour < 18) return locale.tr('good_afternoon');
    return locale.tr('good_evening');
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final user = userController.userData?.user;
    final date = locale.DateFormat.MMMMEEEEd(
      context.locale.languageCode,
    ).format(DateTime.now());
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(24, 14, 20, 0),
            child: Reveal(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          date.toUpperCase(),
                          style: context.text.labelSmall,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${_greeting()}${Directionality.of(context) == TextDirection.rtl ? '، ' : ', '}${user?.firstName.capitalizeFirst ?? ''}',
                          style: context.text.headlineMedium,
                        ),
                      ],
                    ),
                  ),
                  Pressable(
                    onTap: () => Get.find<HomeScreenController>(
                      tag: kHomeScreenControllerTag,
                    ).changeHomeScreen(HomeScreens.profile),
                    child: AuthorAvatar(
                      url: user?.image ?? '',
                      name: user?.fullName ?? '',
                      size: 48,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Reveal(
              index: 1,
              child: book != null
                  ? _ContinueCard(book: book!)
                  : GetBuilder<AllBooksController>(
                      init: AllBooksController(),
                      tag: kAllBooksControllerTag,
                      builder: (controller) {
                        if (controller.loadingData &&
                            controller.booksList.isEmpty) {
                          return const Skeleton(height: 190, radius: 28);
                        }
                        if (controller.booksList.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        final pick = [...controller.booksList]
                          ..sort((a, b) => b.rating.compareTo(a.rating));
                        final index = DateTime.now().day % 3;
                        return SmoothSwitcher(
                          child: _PickCard(
                            book: pick[index.clamp(0, pick.length - 1)],
                          ),
                        );
                      },
                    ),
            ),
          ),
          SizedBox(height: p.isDark ? 4 : 0),
        ],
      ),
    );
  }
}

class _ContinueCard extends StatelessWidget {
  const _ContinueCard({required this.book});

  final SingleBook book;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final onCard = p.isDark ? p.ink : p.onPrimary;
    return _HeroCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
            child: Hero(
              tag: 'continue-${book.id}',
              child: BookImageWidget(
                url: book.cover,
                title: book.title,
                elevated: true,
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  locale.tr('continue_reading').toUpperCase(),
                  style: context.text.labelSmall?.copyWith(
                    color: p.accent,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  book.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.headlineSmall?.copyWith(color: onCard),
                ),
                Text(
                  book.author.name,
                  style: context.text.bodySmall?.copyWith(
                    color: onCard.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 14),
                Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: AppLinearLoadingIndicator(
                          value: book.readPercentage.value,
                          trackColor: onCard.withValues(alpha: 0.15),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${(book.readPercentage.value * 100).floor()}%',
                        style: context.text.labelMedium?.copyWith(
                          color: onCard,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                GeneralAppActionsButton(
                  compact: true,
                  onTap: () => AppNav.to(() => PdfViewerScreen(book: book)),
                  title: locale.tr('continue_reading'),
                  icon: Icons.menu_book_rounded,
                  color: p.accent,
                  titleColor: const Color(0xFF241A0E),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PickCard extends StatelessWidget {
  const _PickCard({required this.book});

  final SingleBook book;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final onCard = p.isDark ? p.ink : p.onPrimary;
    return Pressable(
      scale: 0.98,
      onTap: () => AppNav.to(
        () => BookDetailsScreen(book: book, heroTag: 'pick-${book.id}'),
      ),
      child: _HeroCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale.tr('pick_of_the_day').toUpperCase(),
                    style: context.text.labelSmall?.copyWith(
                      color: p.accent,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.headlineSmall?.copyWith(color: onCard),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    book.author.name,
                    style: context.text.bodySmall?.copyWith(
                      color: onCard.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    book.description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodySmall?.copyWith(
                      color: onCard.withValues(alpha: 0.85),
                      height: 1.55,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            SizedBox(
              width: 92,
              child: Transform.rotate(
                angle: 0.06,
                child: Hero(
                  tag: 'pick-${book.id}',
                  child: BookImageWidget(
                    url: book.cover,
                    title: book.title,
                    elevated: true,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Deep green card with a soft lamp-light glow in one corner.
class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final base = p.isDark ? p.primarySoft : p.primary;
    return AnimatedContainer(
      duration: Motion.calm,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: RadialGradient(
          center: AlignmentDirectional.topEnd.resolve(
            Directionality.of(context),
          ),
          radius: 1.4,
          colors: [
            Color.lerp(base, p.accent, 0.28)!,
            base,
            Color.lerp(base, Colors.black, 0.18)!,
          ],
          stops: const [0, 0.55, 1],
        ),
        boxShadow: p.isDark
            ? null
            : [
                BoxShadow(
                  color: base.withValues(alpha: 0.35),
                  blurRadius: 30,
                  offset: const Offset(0, 16),
                  spreadRadius: -12,
                ),
              ],
      ),
      child: child,
    );
  }
}
