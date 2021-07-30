import 'package:flutter/material.dart';
import 'package:toc_toc/src/UI/Home/Widgets/widgets_home.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

List<TargetFocus> targetsHome = <TargetFocus>[];
TutorialCoachMark tutorialCoachMark;
final prefs = PreferencesUser();

/*Tutorial options home*/
void initTutorialHome(GlobalKey keyMenu, GlobalKey keyHouse) {
  prefs.viewTutorialHome = '1';
  targetsHome.add(
    TargetFocus(
      identify: "Target 0",
      keyTarget: keyMenu,
      contents: [
        target(Strings.msg_tutorial_home_menu,ContentAlign.bottom),
      ],
    ),
  );
  targetsHome.add(
    TargetFocus(
      identify: "Target 1",
      keyTarget: keyHouse,
      contents: [
        target(Strings.msg_tutorial_home_service,ContentAlign.bottom),
      ],
    ),
  );
}

/*View tutorialHome*/
void showTutorialHome(BuildContext context) {
  tutorialCoachMark = TutorialCoachMark(
    context,
    targets: targetsHome,
    colorShadow: CustomColors.blackText,
    textSkip: Strings.skip,
    textStyleSkip: TextStyle(
        color: CustomColors.white,
        fontSize: Dimens.fontSize19,
        fontFamily: Strings.font_semiBold
    ),
    paddingFocus: 10,
    opacityShadow: 0.8,
    onFinish: () {
      print("finish");
    },
    onClickTarget: (target) {
      print('onClickTarget: $target');
    },
    onSkip: () {
      print("skip");
    },
    onClickOverlay: (target) {
      print('onClickOverlay: $target');
    },
  )..show();
}
