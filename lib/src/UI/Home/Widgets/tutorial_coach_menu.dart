import 'package:flutter/material.dart';
import 'package:toc_toc/src/UI/Home/Widgets/widgets_home.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

List<TargetFocus> targetsMenu = <TargetFocus>[];
TutorialCoachMark tutorialCoachMark;
final prefs = PreferencesUser();

/*Tutorial options menu principal*/
void initTutorialMenu(GlobalKey keyHome, GlobalKey keyNotifications, GlobalKey keyBookings, GlobalKey keyOrders,
    GlobalKey keyAddress, GlobalKey keyCenterHelp, GlobalKey keyKnow, GlobalKey keyLogOut) {
  prefs.viewTutorialMenu = '1';
  targetsMenu.add(
    TargetFocus(
      identify: "Target 0",
      keyTarget: keyHome,
      contents: [
        target(Strings.msg_tutorial_menu_home,ContentAlign.bottom),
      ],
    ),
  );
  targetsMenu.add(
    TargetFocus(
      identify: "Target 1",
      keyTarget: keyNotifications,
      contents: [
        target(Strings.msg_tutorial_menu_not,ContentAlign.bottom),
      ],
    ),
  );
  targetsMenu.add(
    TargetFocus(
      identify: "Target 2",
      keyTarget: keyBookings,
      contents: [
        target(Strings.msg_tutorial_menu_booking,ContentAlign.bottom),
      ],
    ),
  );
  targetsMenu.add(
    TargetFocus(
      identify: "Target 3",
      keyTarget: keyOrders,
      contents: [
        target(Strings.msg_tutorial_menu_orders,ContentAlign.bottom),
      ],
    ),
  );
  targetsMenu.add(
    TargetFocus(
      identify: "Target 4",
      keyTarget: keyAddress,
      contents: [
        target(Strings.msg_tutorial_menu_address,ContentAlign.bottom),
      ],
    ),
  );
  targetsMenu.add(
    TargetFocus(
      identify: "Target 5",
      keyTarget: keyCenterHelp,
      contents: [
        target(Strings.msg_tutorial_menu_help,ContentAlign.bottom),
      ],
    ),
  );
  targetsMenu.add(
    TargetFocus(
      identify: "Target 6",
      keyTarget: keyKnow,
      contents: [
        target(Strings.msg_tutorial_menu_know,ContentAlign.top),
      ],
    ),
  );
  targetsMenu.add(
    TargetFocus(
      identify: "Target 7",
      keyTarget: keyLogOut,
      contents: [
        target(Strings.msg_tutorial_menu_logout,ContentAlign.top),
      ],
    ),
  );
}

/*View tutorial Menu*/
void showTutorialMenu(BuildContext context) {
  tutorialCoachMark = TutorialCoachMark(
    context,
    textStyleSkip: TextStyle(
      fontSize: Dimens.fontSize19,
      fontFamily: Strings.font_semiBold,
      color: CustomColors.white,
    ),
    targets: targetsMenu,
    colorShadow: CustomColors.blackText,
    textSkip: Strings.skip,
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
