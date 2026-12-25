import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../constants/const_locales.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

Future selectLangDialog() {
  Locale currentLang = Get.locale ?? kEnglishLocale;
  BuildContext context = Get.context!;
  return Get.dialog(
    Center(
      child: SizedBox(
        width: MediaQuery.of(Get.context!).size.width * 0.9,
        child: Material(
          borderRadius: BorderRadius.circular(12),
          color: Theme.of(Get.context!).cardColor,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20.w,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Row(
                    children: [
                      Text(
                        locale.tr('select_language'),
                        style: Theme.of(context).textTheme.subtitle1,
                      ),
                    ],
                  ),
                ),

                /// lang dropdown button
                Container(
                  decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Theme.of(Get.context!).hintColor,
                      )),
                  child: StatefulBuilder(
                    builder: (context, setState) {
                      return SizedBox(
                        width: 300.w,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15.w,
                            vertical: 5.h,
                          ),
                          child: DropdownButton<Locale>(
                            dropdownColor: Theme.of(context).cardColor,
                            underline: const SizedBox(
                              height: 0,
                            ),
                            isExpanded: true,
                            value: currentLang,
                            items: [
                              /// arabic option
                              DropdownMenuItem(
                                value: kArabicLocale,
                                child: Text(
                                  'العربية',
                                  style: currentLang == kArabicLocale
                                      ? Theme.of(context).textTheme.subtitle2
                                      : Theme.of(context).textTheme.caption,
                                ),
                              ),

                              /// english option
                              DropdownMenuItem(
                                value: kEnglishLocale,
                                child: Text(
                                  'English',
                                  style: currentLang == kEnglishLocale
                                      ? Theme.of(context).textTheme.subtitle2
                                      : Theme.of(context).textTheme.caption,
                                ),
                              ),

                              /// Deutsche option
                              DropdownMenuItem(
                                value: kGermanLocale,
                                child: Text(
                                  'Deutsche',
                                  style: currentLang == kGermanLocale
                                      ? Theme.of(context).textTheme.subtitle2
                                      : Theme.of(context).textTheme.caption,
                                ),
                              ),
                            ],
                            onChanged: (Locale? value) {
                              setState(() {
                                currentLang = value ?? kEnglishLocale;
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),

                /// set and cancel buttons row widget
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 5.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        style: ButtonStyle(
                          padding: MaterialStateProperty.all(EdgeInsets.zero),
                        ),
                        onPressed: () => Get.back(),
                        child: Text(
                          locale.tr('cancel').toUpperCase(),
                          style:
                              Theme.of(context).textTheme.bodyText2?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      TextButton(
                        style: ButtonStyle(
                          padding: MaterialStateProperty.all(EdgeInsets.zero),
                        ),
                        onPressed: () {
                          Get.back();
                          context.setLocale(currentLang);
                          Get.updateLocale(currentLang);
                        },
                        child: Text(
                          locale.tr('set').toUpperCase(),
                          style:
                              Theme.of(context).textTheme.subtitle1?.copyWith(
                                    fontSize: 14.sp,
                                  ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
