import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/control/authors_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/screen/about_author/about_author_screen.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';

class TopAuthorsList extends StatelessWidget {
  const TopAuthorsList({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Text(
            locale.tr('top_authors'),
            style: Theme.of(context).textTheme.headline5,
          ),
        ),
        GetBuilder<AuthorsController>(
            init: AuthorsController(),
            tag: kAuthorsControllerTag,
            builder: (controller) {
              if (controller.loadingData) {
                return const AppLoadingIndicator();
              }

              if (controller.hasError) {
                return LoadingErrorWidget(
                  message: locale.tr('default_error_message'),
                  onTap: controller.getAuthors,
                );
              }

              if (controller.authors.isEmpty) {
                return Container();
              }

              return Container(
                color: Theme.of(context).primaryColor,
                height: 140,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: controller.authors.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: SizedBox(
                          width: 87,
                          child: GestureDetector(
                            onTap: () => Get.to(() => AboutAuthorScreen(
                                  author: controller.authors[index],
                                )),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 5.h,
                                ),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(13),
                                  child: SizedBox(
                                    height: 71,
                                    width: 87,
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          controller.authors[index].picture,
                                      placeholder: (context, url) {
                                        return const AppLoadingIndicator();
                                      },
                                      fit: BoxFit.fitWidth,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  controller.authors[index].name,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyText1
                                      ?.copyWith(
                                        color: Theme.of(context).cardColor,
                                      ),
                                  maxLines: 2,
                                  textAlign: TextAlign.center,
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
              );
            }),
      ],
    );
  }
}
