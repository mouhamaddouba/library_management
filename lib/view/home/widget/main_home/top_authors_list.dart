import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/control/authors_controller.dart';
import 'package:library_management/view/screen/about_author/about_author_screen.dart';
import '../../../../util/constants/const_controller_tags.dart';
import '../../../../util/motion/page_transition.dart';
import '../../../../util/motion/pressable.dart';
import '../../../../util/motion/reveal.dart';
import '../../../../util/motion/skeleton.dart';
import '../../../../util/motion/smooth_switcher.dart';
import '../../../../util/theme/app_palette.dart';
import '../../../widget/general/author_avatar.dart';
import '../../../widget/general/loading_error_widget.dart';

class TopAuthorsList extends StatelessWidget {
  const TopAuthorsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: GetBuilder<AuthorsController>(
        init: AuthorsController(),
        tag: kAuthorsControllerTag,
        builder: (controller) {
          Widget child;
          if (controller.loadingData && controller.authors.isEmpty) {
            child = ListView.separated(
              key: const ValueKey('loading'),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: 5,
              separatorBuilder: (_, _) => const SizedBox(width: 18),
              itemBuilder: (_, _) => const Column(
                children: [
                  Skeleton(width: 68, height: 68, shape: BoxShape.circle),
                  SizedBox(height: 10),
                  Skeleton(width: 56, height: 10, radius: 6),
                ],
              ),
            );
          } else if (controller.hasError) {
            child = LoadingErrorWidget(onTap: controller.getAuthors);
          } else {
            child = ListView.separated(
              key: const ValueKey('content'),
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: controller.authors.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final author = controller.authors[index];
                return Reveal(
                  index: index,
                  axis: Axis.horizontal,
                  child: Pressable(
                    onTap: () =>
                        AppNav.to(() => AboutAuthorScreen(author: author)),
                    child: SizedBox(
                      width: 78,
                      child: Column(
                        children: [
                          Hero(
                            tag: 'author-${author.id}',
                            child: AuthorAvatar(
                              url: author.picture,
                              name: author.name,
                              size: 70,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            author.name,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.labelMedium?.copyWith(
                              color: context.palette.ink,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return SmoothSwitcher(child: child);
        },
      ),
    );
  }
}
