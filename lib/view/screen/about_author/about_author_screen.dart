import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/model/authors_model.dart';
import 'package:library_management/view/screen/about_author/widget/author_books_builder.dart';
import '../../../util/motion/reveal.dart';
import '../../../util/theme/app_palette.dart';
import '../../widget/general/author_avatar.dart';
import '../../widget/general/general_back_button.dart';

class AboutAuthorScreen extends StatelessWidget {
  const AboutAuthorScreen({super.key, required this.author});
  final SingleAuthor author;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [p.primarySoft, p.paper],
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(16, 8, 16, 0),
                      child: Row(children: [GeneralBackButton()]),
                    ),
                    Hero(
                      tag: 'author-${author.id}',
                      child: AuthorAvatar(
                        url: author.picture,
                        name: author.name,
                        size: 118,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Reveal(
                      child: Text(
                        author.name,
                        textAlign: TextAlign.center,
                        style: context.text.headlineMedium,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Reveal(
                      index: 1,
                      child: Text(
                        locale.tr('author'),
                        style: context.text.labelMedium,
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Reveal(
              index: 2,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: p.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: p.line),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.format_quote_rounded, color: p.accent),
                        const SizedBox(width: 6),
                        Text(
                          locale.tr('about_me'),
                          style: context.text.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(author.bio, style: context.text.bodyMedium),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 28, 24, 8),
              child: Text(
                locale.tr('books_by_author'),
                style: context.text.headlineSmall,
              ),
            ),
          ),
          SliverToBoxAdapter(child: AuthorBooksBuilder(authorId: author.id)),
          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.paddingOf(context).bottom + 24),
          ),
        ],
      ),
    );
  }
}
