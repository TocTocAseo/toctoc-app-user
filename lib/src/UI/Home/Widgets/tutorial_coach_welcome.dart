import 'package:flutter/material.dart';
import 'package:toc_toc/src/UI/Home/Widgets/widgets_home.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

List<TargetFocus> targetsWelcome = <TargetFocus>[];
TutorialCoachMark tutorialCoachMark;

/*Tutorial options home*/
void initTutorialWelcome(GlobalKey keyBtn) {
  targetsWelcome.add(
    TargetFocus(
      identify: "Target 0",
      keyTarget: keyBtn,
      contents: [
        target(Strings.msg_tutorial_welcome_home,ContentAlign.top),
      ],
    ),
  );
}

/*View tutorialHome*/
void showTutorialWelcome(BuildContext context) {
  tutorialCoachMark = TutorialCoachMark(
    context,
    targets: targetsWelcome,
    colorShadow: CustomColors.blackText,
    textSkip: Strings.skip,
    textStyleSkip: TextStyle(
        color: CustomColors.white,
        fontSize: Dimens.fontSize19,
        fontFamily: Strings.font_semiBold
    ),
    paddingFocus: 10,
    opacityShadow: 0.7,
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
