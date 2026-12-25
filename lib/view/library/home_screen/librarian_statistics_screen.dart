import 'dart:math' as math;
import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/control/librarian/library_books_controller.dart';
import 'package:library_management/control/librarian/library_requests_controller.dart';
import 'package:library_management/model/bookshelf_model.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/book_details/book_details_screen.dart';
import 'package:library_management/view/library/home_screen/widget/statistics/statistics_item.dart';
import '../../../util/constants/const_assets.dart';
import '../../../util/motion/count_up.dart';
import '../../../util/motion/motion.dart';
import '../../../util/motion/page_transition.dart';
import '../../../util/motion/pressable.dart';
import '../../../util/motion/reveal.dart';
import '../../../util/motion/skeleton.dart';
import '../../../util/motion/smooth_switcher.dart';
import '../../../util/theme/app_palette.dart';
import '../../widget/general/author_avatar.dart';
import '../../widget/general/book_image_widget.dart';
import '../../widget/general/loading_error_widget.dart';
import '../../widget/general/no_data_widget.dart';
import '../../widget/general/section_header.dart';

/// Dashboard of the librarian: a greeting, the revenue of the library,
/// four quiet numbers and the latest sales and borrowings.
class LibrarianStatisticsScreen extends StatelessWidget {
  const LibrarianStatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return SafeArea(
      bottom: false,
      child: GetBuilder<LibraryBooksController>(
        init: LibraryBooksController(),
        tag: kLibrarianBooksControllerTag,
        builder: (books) => GetBuilder<LibraryRequestsController>(
          init: LibraryRequestsController(),
          tag: kLibraryRequestsControllerTag,
          builder: (requests) {
            final loading =
                (books.loadingData && books.library == null) ||
                (requests.loadingData && requests.requests.isEmpty);
            final failed = books.hasError || requests.hasError;

            Future<void> refresh() async {
              await Future.wait([
                Future.value(books.getLibrarianBooks()),
                requests.getRequests(),
              ]);
            }

            return RefreshIndicator(
              color: p.primary,
              backgroundColor: p.surface,
              onRefresh: refresh,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: _Greeting(libraryName: books.library?.name ?? ''),
                  ),
                  SliverToBoxAdapter(
                    child: SmoothSwitcher(
                      child: loading
                          ? const _DashboardSkeleton(key: ValueKey('loading'))
                          : failed
                          ? Padding(
                              key: const ValueKey('error'),
                              padding: const EdgeInsets.only(top: 40),
                              child: LoadingErrorWidget(onTap: refresh),
                            )
                          : _Dashboard(
                              key: const ValueKey('content'),
                              books: books,
                              requests: requests,
                            ),
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: bottom + 32)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.libraryName});

  final String libraryName;

  String get _greetingKey {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'good_morning';
    if (hour < 18) return 'good_afternoon';
    return 'good_evening';
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final code = librarianDateLocale();
    final todayText = formatLibrarianDate(
      code == 'ar' ? 'EEEE، d MMMM' : 'EEEE, d MMMM',
      DateTime.now(),
    );
    return Reveal(
      offset: 10,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(24, 18, 24, 22),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    todayText,
                    style: context.text.labelMedium?.copyWith(
                      color: p.accent,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    locale.tr(_greetingKey),
                    style: context.text.headlineMedium,
                  ),
                  const SizedBox(height: 2),
                  AnimatedSize(
                    duration: Motion.standard,
                    curve: Motion.ease,
                    alignment: AlignmentDirectional.topStart,
                    child: libraryName.isEmpty
                        ? const SizedBox(width: double.infinity)
                        : Row(
                            children: [
                              Icon(
                                Icons.local_library_rounded,
                                size: 15,
                                color: p.inkSoft,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  libraryName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.text.bodyMedium?.copyWith(
                                    color: p.inkSoft,
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            AnimatedSwitcher(
              duration: Motion.standard,
              child: AuthorAvatar(
                key: ValueKey(libraryName),
                url: '',
                name: libraryName.isEmpty ? '·' : libraryName,
                size: 52,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dashboard extends StatelessWidget {
  const _Dashboard({super.key, required this.books, required this.requests});

  final LibraryBooksController books;
  final LibraryRequestsController requests;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final library = books.library;
    final bookList = library?.books ?? const [];
    final copies = bookList.fold<int>(0, (sum, b) => sum + b.copies);
    final latest = [...requests.requests]
      ..sort(
        (a, b) => (b.createdAt ?? DateTime(2000)).compareTo(
          a.createdAt ?? DateTime(2000),
        ),
      );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Reveal(index: 1, child: _RevenueCard(requests: requests)),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            primary: false,
            padding: EdgeInsets.zero,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 1.32,
            children: [
              StatisticsItem(
                index: 2,
                title: locale.tr('stat_titles'),
                value: bookList.length,
                svgIcon: kSVGIconsPath + kBookIcon,
                tint: p.primary,
              ),
              StatisticsItem(
                index: 3,
                title: locale.tr('stat_copies'),
                value: copies,
                icon: Icons.layers_rounded,
                tint: p.accent,
              ),
              StatisticsItem(
                index: 4,
                title: locale.tr('stat_sales'),
                value: requests.salesCount,
                icon: Icons.shopping_bag_rounded,
                tint: p.isDark ? p.primary : const Color(0xFF2F6B73),
              ),
              StatisticsItem(
                index: 5,
                title: locale.tr('stat_borrowings'),
                value: requests.borrowCount,
                icon: Icons.schedule_rounded,
                tint: p.rose,
              ),
            ],
          ),
        ),
        SectionHeader(title: locale.tr('latest_sales')),
        if (latest.isEmpty)
          NoDataWidget(
            message: locale.tr('no_requests_yet'),
            icon: Icons.receipt_long_rounded,
          )
        else
          SizedBox(
            height: 268,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: math.min(latest.length, 10),
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (context, index) => Reveal(
                index: index + 4,
                axis: Axis.horizontal,
                child: _LatestSaleItem(
                  request: latest[index],
                  libraryId: library?.id ?? '',
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _RevenueCard extends StatelessWidget {
  const _RevenueCard({required this.requests});

  final LibraryRequestsController requests;

  /// revenue of each of the last seven days, oldest first
  List<double> _week() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final days = List<double>.filled(7, 0);
    for (final r in requests.requests) {
      final at = r.createdAt?.toLocal();
      if (at == null) continue;
      final day = DateTime(at.year, at.month, at.day);
      final diff = today.difference(day).inDays;
      if (diff >= 0 && diff < 7) days[6 - diff] += r.price;
    }
    return days;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final fg = p.onPrimary;
    final week = _week();
    final weekTotal = week.fold<double>(0, (a, b) => a + b);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            p.primary,
            Color.lerp(
              p.primary,
              p.isDark ? Colors.white : Colors.black,
              p.isDark ? 0.08 : 0.28,
            )!,
          ],
        ),
        boxShadow: p.isDark
            ? null
            : [
                BoxShadow(
                  color: p.primary.withValues(alpha: 0.32),
                  blurRadius: 30,
                  offset: const Offset(0, 16),
                  spreadRadius: -12,
                ),
              ],
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -60,
            top: -70,
            child: CustomPaint(
              size: const Size(220, 220),
              painter: _RingsPainter(color: p.accent),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: fg.withValues(alpha: 0.14),
                      ),
                      child: Icon(
                        Icons.account_balance_wallet_rounded,
                        size: 17,
                        color: fg,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      locale.tr('total_revenue'),
                      style: context.text.labelLarge?.copyWith(
                        color: fg.withValues(alpha: 0.86),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: CountUp(
                          value: requests.revenue,
                          format: formatLibrarianNumber,
                          style: context.text.displaySmall?.copyWith(
                            color: fg,
                            height: 1.05,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      librarianCurrencyUnit(),
                      style: context.text.titleMedium?.copyWith(
                        color: fg.withValues(alpha: 0.78),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  locale.tr(
                    'revenue_week',
                    namedArgs: {'amount': formatLibrarianMoney(weekTotal)},
                  ),
                  style: context.text.bodySmall?.copyWith(
                    color: fg.withValues(alpha: 0.72),
                  ),
                ),
                const SizedBox(height: 18),
                _WeekBars(values: week, color: fg, highlight: p.accent),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _HeroPill(
                      icon: Icons.shopping_bag_rounded,
                      text: '${requests.salesCount} ${locale.tr('stat_sales')}',
                      color: fg,
                    ),
                    const SizedBox(width: 8),
                    _HeroPill(
                      icon: Icons.schedule_rounded,
                      text:
                          '${requests.borrowCount} ${locale.tr('stat_borrowings')}',
                      color: fg,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  const _HeroPill({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: color.withValues(alpha: 0.9)),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.labelSmall?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Seven soft bars for the revenue of the last week; today in brass.
class _WeekBars extends StatelessWidget {
  const _WeekBars({
    required this.values,
    required this.color,
    required this.highlight,
  });

  final List<double> values;
  final Color color;
  final Color highlight;

  @override
  Widget build(BuildContext context) {
    final maxValue = values.fold<double>(0, math.max);
    final now = DateTime.now();
    return SizedBox(
      height: 70,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < values.length; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(
                        begin: 0,
                        end: maxValue == 0 ? 0 : values[i] / maxValue,
                      ),
                      duration: Motion.slow + Motion.stagger * i,
                      curve: Motion.ease,
                      builder: (context, t, _) => Container(
                        height: 6 + 38 * t,
                        decoration: BoxDecoration(
                          color: i == values.length - 1
                              ? highlight
                              : color.withValues(alpha: 0.22 + 0.4 * t),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      librarianDateLocale() == 'ar'
                          ? formatLibrarianDate(
                              'EEEEE',
                              now.subtract(Duration(days: 6 - i)),
                            )
                          : formatLibrarianDate(
                              'E',
                              now.subtract(Duration(days: 6 - i)),
                            ).characters.take(2).toString(),
                      maxLines: 1,
                      overflow: TextOverflow.clip,
                      style: context.text.labelSmall?.copyWith(
                        color: color.withValues(
                          alpha: i == values.length - 1 ? 0.95 : 0.6,
                        ),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _RingsPainter extends CustomPainter {
  _RingsPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    for (var i = 1; i <= 5; i++) {
      canvas.drawCircle(
        center,
        size.width * 0.1 * i,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = color.withValues(alpha: 0.10 + 0.04 * (5 - i)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingsPainter old) => old.color != color;
}

class _LatestSaleItem extends StatelessWidget {
  const _LatestSaleItem({required this.request, required this.libraryId});

  final SingleBookshelf request;
  final String libraryId;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final book = request.book;
    return Pressable(
      onTap: () =>
          AppNav.to(() => BookDetailsScreen(book: book, libraryID: libraryId)),
      child: SizedBox(
        width: 132,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BookImageWidget(
              url: book.cover,
              title: book.title,
              author: book.author.name,
              radius: 14,
              elevated: !p.isDark,
            ),
            const SizedBox(height: 10),
            Text(
              book.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.titleSmall,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Flexible(
                  child: RequestTypeChip(type: request.type, dense: true),
                ),
                const SizedBox(width: 6),
                Text(
                  formatLibrarianNumber(request.price),
                  maxLines: 1,
                  style: context.text.labelMedium?.copyWith(
                    color: p.ink,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardSkeleton extends StatelessWidget {
  const _DashboardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Skeleton(height: 262, radius: 28),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            primary: false,
            padding: EdgeInsets.zero,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 1.32,
            children: List.generate(4, (_) => const Skeleton(radius: 24)),
          ),
          const SizedBox(height: 32),
          const Skeleton(width: 170, height: 22, radius: 8),
          const SizedBox(height: 16),
          Row(
            children: List.generate(
              3,
              (_) => const Padding(
                padding: EdgeInsetsDirectional.only(end: 16),
                child: Skeleton(width: 96, height: 144, radius: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
