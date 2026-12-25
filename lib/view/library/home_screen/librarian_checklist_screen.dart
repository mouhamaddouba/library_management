import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import '../../../control/librarian/library_books_controller.dart';
import '../../../control/librarian/library_requests_controller.dart';
import '../../../model/bookshelf_model.dart';
import '../../../util/constants/const_controller_tags.dart';
import '../../../util/motion/motion.dart';
import '../../../util/motion/page_transition.dart';
import '../../../util/motion/pressable.dart';
import '../../../util/motion/reveal.dart';
import '../../../util/motion/skeleton.dart';
import '../../../util/motion/smooth_switcher.dart';
import '../../../util/show_toast.dart';
import '../../../util/theme/app_palette.dart';
import '../../book_details/book_details_screen.dart';
import '../../widget/general/book_image_widget.dart';
import '../../widget/general/loading_error_widget.dart';
import '../../widget/general/no_data_widget.dart';
import '../../widget/general/segmented_switch.dart';
import 'book_request_respond_button.dart';
import 'widget/statistics/statistics_item.dart';

/// Purchases and borrowings made at the library, each waiting for the
/// librarian to accept or decline it.
class LibrarianCheckListScreen extends StatefulWidget {
  const LibrarianCheckListScreen({super.key});

  @override
  State<LibrarianCheckListScreen> createState() =>
      _LibrarianCheckListScreenState();
}

class _LibrarianCheckListScreenState extends State<LibrarianCheckListScreen> {
  /// 0 all, 1 purchases, 2 borrowings
  int _filter = 0;

  List<SingleBookshelf> _visible(LibraryRequestsController controller) {
    final list =
        controller.requests.where((r) {
          if (_filter == 1) return r.type == 'buy';
          if (_filter == 2) return r.type == 'borrow';
          return true;
        }).toList()..sort(
          (a, b) => (b.createdAt ?? DateTime(2000)).compareTo(
            a.createdAt ?? DateTime(2000),
          ),
        );
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return SafeArea(
      bottom: false,
      child: GetBuilder<LibraryRequestsController>(
        init: LibraryRequestsController(),
        tag: kLibraryRequestsControllerTag,
        builder: (controller) {
          final pending = controller.requests
              .where(
                (r) => controller.decisionOf(r.id) == RequestDecision.pending,
              )
              .length;
          final visible = _visible(controller);

          final Widget body;
          if (controller.loadingData && controller.requests.isEmpty) {
            body = const _ChecklistSkeleton(key: ValueKey('loading'));
          } else if (controller.hasError && controller.requests.isEmpty) {
            body = Padding(
              key: const ValueKey('error'),
              padding: const EdgeInsets.only(top: 40),
              child: LoadingErrorWidget(onTap: controller.getRequests),
            );
          } else if (visible.isEmpty) {
            body = NoDataWidget(
              key: ValueKey('empty-$_filter'),
              icon: Icons.inbox_rounded,
              message: locale.tr('no_requests_yet'),
            );
          } else {
            body = Column(
              key: ValueKey('list-$_filter'),
              children: [
                for (var i = 0; i < visible.length; i++)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                    child: Reveal(
                      index: i,
                      child: _RequestCard(
                        request: visible[i],
                        decision: controller.decisionOf(visible[i].id),
                        onDecide: (decision) {
                          controller.decide(visible[i].id, decision);
                          if (decision == RequestDecision.accepted) {
                            showAppToast(
                              locale.tr('request_accepted'),
                              tone: ToastTone.success,
                            );
                          } else if (decision == RequestDecision.declined) {
                            showAppToast(
                              locale.tr('request_declined'),
                              icon: Icons.close_rounded,
                            );
                          }
                        },
                      ),
                    ),
                  ),
              ],
            );
          }

          return RefreshIndicator(
            color: p.primary,
            backgroundColor: p.surface,
            onRefresh: controller.getRequests,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverToBoxAdapter(
                  child: Reveal(
                    offset: 10,
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        24,
                        18,
                        24,
                        18,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            locale.tr('checklist'),
                            style: context.text.headlineMedium,
                          ),
                          const SizedBox(height: 2),
                          AnimatedSwitcher(
                            duration: Motion.standard,
                            child: Text(
                              controller.requests.isEmpty
                                  ? locale.tr('purchases_and_borrowing')
                                  : pending == 0
                                  ? locale.tr('all_requests_reviewed')
                                  : locale.tr(
                                      'requests_waiting',
                                      namedArgs: {'count': '$pending'},
                                    ),
                              key: ValueKey(pending),
                              style: context.text.bodyMedium?.copyWith(
                                color: p.inkSoft,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Reveal(
                    index: 1,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                      child: SegmentedSwitch(
                        height: 44,
                        labels: [
                          locale.tr('filter_all'),
                          locale.tr('filter_purchases'),
                          locale.tr('filter_borrowings'),
                        ],
                        selected: _filter,
                        onChanged: (i) => setState(() => _filter = i),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SmoothSwitcher(child: body)),
                SliverToBoxAdapter(child: SizedBox(height: bottom + 24)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({
    required this.request,
    required this.decision,
    required this.onDecide,
  });

  final SingleBookshelf request;
  final RequestDecision decision;
  final ValueChanged<RequestDecision> onDecide;

  void _openBook() {
    String libraryId = '';
    if (Get.isRegistered<LibraryBooksController>(
      tag: kLibrarianBooksControllerTag,
    )) {
      final LibraryBooksController books = Get.find(
        tag: kLibrarianBooksControllerTag,
      );
      libraryId = books.library?.id ?? '';
    }
    AppNav.to(
      () => BookDetailsScreen(book: request.book, libraryID: libraryId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final book = request.book;
    final date = request.createdAt == null
        ? ''
        : formatLibrarianDate('d MMM · HH:mm', request.createdAt!.toLocal());
    final reader = request.userName.trim().isEmpty
        ? locale.tr('a_reader')
        : request.userName;

    return LibrarianCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Pressable(
            onTap: _openBook,
            scale: 0.98,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 64,
                  child: BookImageWidget(
                    url: book.cover,
                    title: book.title,
                    author: book.author.name,
                    radius: 10,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              book.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: context.text.titleMedium?.copyWith(
                                height: 1.3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 110),
                            child: RequestTypeChip(type: request.type),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.person_rounded,
                            size: 14,
                            color: p.inkFaint,
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              reader,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.text.bodySmall?.copyWith(
                                color: p.inkSoft,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Text(
                              formatLibrarianMoney(request.price),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.text.titleSmall?.copyWith(
                                color: p.primary,
                              ),
                            ),
                          ),
                          if (date.isNotEmpty)
                            Text(
                              date,
                              style: context.text.labelSmall?.copyWith(
                                color: p.inkFaint,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          AnimatedSize(
            duration: Motion.calm,
            curve: Motion.ease,
            alignment: Alignment.topCenter,
            child: SmoothSwitcher(
              child: decision == RequestDecision.pending
                  ? Padding(
                      key: const ValueKey('pending'),
                      padding: const EdgeInsets.only(top: 14),
                      child: Row(
                        children: [
                          Expanded(
                            child: BookRequestRespondButton(
                              isAccept: true,
                              onTap: () => onDecide(RequestDecision.accepted),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: BookRequestRespondButton(
                              isAccept: false,
                              onTap: () => onDecide(RequestDecision.declined),
                            ),
                          ),
                        ],
                      ),
                    )
                  : Padding(
                      key: ValueKey(decision),
                      padding: const EdgeInsets.only(top: 12),
                      child: _DecisionRow(
                        decision: decision,
                        onUndo: () => onDecide(RequestDecision.pending),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DecisionRow extends StatelessWidget {
  const _DecisionRow({required this.decision, required this.onUndo});

  final RequestDecision decision;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final accepted = decision == RequestDecision.accepted;
    final color = accepted ? p.primary : p.rose;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 6, 8),
      decoration: BoxDecoration(
        color: (accepted ? p.primarySoft : p.roseSoft).withValues(
          alpha: p.isDark ? 0.9 : 0.6,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.4, end: 1),
            duration: Motion.calm,
            curve: Motion.spring,
            builder: (context, t, child) =>
                Transform.scale(scale: t, child: child),
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(
                accepted ? Icons.check_rounded : Icons.close_rounded,
                size: 16,
                color: p.onPrimary,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              locale.tr(accepted ? 'request_accepted' : 'request_declined'),
              style: context.text.labelLarge?.copyWith(
                color: p.isDark ? color : Color.lerp(color, p.ink, 0.2),
              ),
            ),
          ),
          Pressable(
            onTap: onUndo,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.undo_rounded, size: 15, color: p.inkSoft),
                  const SizedBox(width: 4),
                  Text(locale.tr('undo'), style: context.text.labelMedium),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChecklistSkeleton extends StatelessWidget {
  const _ChecklistSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        4,
        (_) => Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: LibrarianCard(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Skeleton(width: 64, height: 96, radius: 10),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Skeleton(height: 16, radius: 6),
                          SizedBox(height: 8),
                          Skeleton(width: 110, height: 12, radius: 6),
                          SizedBox(height: 22),
                          Skeleton(width: 80, height: 14, radius: 6),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: const [
                    Expanded(child: Skeleton(height: 46, radius: 23)),
                    SizedBox(width: 10),
                    Expanded(child: Skeleton(height: 46, radius: 23)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
