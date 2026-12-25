import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../view/widget/general/general_app_actions_button.dart';

/// general themed messages dialog used in the app
showAppDialog(
  String message, {
  String? caption,
  bool canBePopped = true,
  Function? acceptFunction,
  Widget? optionalWidget,
  String? acceptMessage,
}) {
  return Get.dialog(
    WillPopScope(
      onWillPop: () async {
        return canBePopped;
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Material(
              color: Theme.of(Get.context!).cardColor,
              borderRadius: BorderRadius.circular(15),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: Get.size.width * 0.7,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 20,
                        ),
                        child: Text(
                          message,
                          textAlign: TextAlign.center,
                          style: Theme.of(Get.context!).textTheme.headline5,
                        ),
                      ),
                      if (caption != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8.0,
                            horizontal: 20,
                          ),
                          child: Text(
                            caption,
                            textAlign: TextAlign.center,
                            style: Theme.of(Get.context!).textTheme.caption,
                          ),
                        ),
                      optionalWidget ?? Container(),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GeneralAppActionsButton(
                          onTap: () {
                            if (acceptFunction == null) {
                              if (canBePopped) {
                                Get.back();
                              }
                            } else {
                              acceptFunction();
                            }
                          },
                          title: acceptMessage ?? locale.tr('ok'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
    barrierDismissible: false,
  );
}
