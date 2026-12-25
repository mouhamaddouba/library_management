import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:library_management/model/authors_model.dart';
import 'package:library_management/util/constants/const_assets.dart';
import 'package:library_management/view/screen/about_author/widget/author_books_builder.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';

class AboutAuthorScreen extends StatelessWidget {
  const AboutAuthorScreen({Key? key, required this.author}) : super(key: key);
  final SingleAuthor author;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        primary: true,
        child: Column(
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  constraints: BoxConstraints(
                    minHeight: 392.h,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 96.h,
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).orientation ==
                                Orientation.portrait
                            ? 158.h
                            : null,
                        child: SvgPicture.asset(
                          kAppLogoVector,
                          color: Theme.of(context).cardColor,
                        ),
                      ),
                    ],
                  ),
                ),

                /// front of stack
                Column(
                  children: [
                    SafeArea(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.arrow_back),
                              color: Theme.of(context).cardColor,
                              onPressed: Get.back,
                            )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    SizedBox(
                      width: 128.w,
                      height: 128.w,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(36),
                          child: CachedNetworkImage(
                            imageUrl: author.picture,
                            fit: BoxFit.fitWidth,
                            placeholder: (context, url) {
                              return const AppLoadingIndicator();
                            },
                          ),
                        ),
                      ),
                    ),
                    Text(
                      author.name,
                      style: Theme.of(context).textTheme.headline4?.copyWith(
                            color: Theme.of(context).cardColor,
                          ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                  ],
                ),
              ],
            ),

            /// about
            Padding(
              padding: EdgeInsets.only(top: 25.h, bottom: 5.h),
              child: Text(
                locale.tr('about_me'),
                style: Theme.of(context).textTheme.headline5,
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 28.w,
              ),
              child: Text(
                author.bio,
                style: Theme.of(context).textTheme.bodyText2,
                textAlign: TextAlign.center,
              ),
            ),

            /// author books
            AuthorBooksBuilder(authorId: author.id),
          ],
        ),
      ),
    );
  }
}
