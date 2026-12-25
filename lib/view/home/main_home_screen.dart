import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/view/home/widget/main_home/continue_read_header.dart';
import 'package:library_management/view/home/widget/main_home/latest_added_books_list.dart';
import 'package:library_management/view/home/widget/main_home/recently_read_list.dart';
import 'package:library_management/view/home/widget/main_home/top_authors_list.dart';
import '../../control/all_books_controller.dart';
import '../../control/authors_controller.dart';
import '../../util/constants/const_controller_tags.dart';
import '../../util/theme/app_palette.dart';
import '../widget/general/section_header.dart';

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  Future<void> _refresh() async {
    await Future.wait([
      Get.find<AllBooksController>(
        tag: kAllBooksControllerTag,
      ).getAuthorBooks(),
      Get.find<AuthorsController>(tag: kAuthorsControllerTag).getAuthors(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return RefreshIndicator(
      onRefresh: _refresh,
      color: p.primary,
      backgroundColor: p.surface,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          const SliverToBoxAdapter(child: ContinueReadScreenHeader()),
          SliverToBoxAdapter(
            child: SectionHeader(title: locale.tr('recently_added')),
          ),
          const SliverToBoxAdapter(child: RecentlyAddedList()),
          SliverToBoxAdapter(
            child: SectionHeader(title: locale.tr('top_authors')),
          ),
          const SliverToBoxAdapter(child: TopAuthorsList()),
          SliverToBoxAdapter(
            child: SectionHeader(title: locale.tr('latest_added')),
          ),
          const LatestAddedBooksList(),
          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.paddingOf(context).bottom + 24),
          ),
        ],
      ),
    );
  }
}
