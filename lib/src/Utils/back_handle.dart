
import 'package:flutter/services.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'dart:async';

import 'package:toc_toc/src/Utils/singleton.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class _BackHandle {
  int _counter = 1;
  static const timeout = const Duration(seconds: 1);
  static const ms = const Duration(milliseconds: 1);
  Singleton singleton = Singleton();

  /*View alert*/
  Future<bool> callToast() async {
    startTimeout();
    if (_counter == 2) {
      SystemNavigator.pop();
    } else if (_counter == 1) {
      functions.openToast(Strings.exit_app);
      _counter++;
      return false;
    }
    return false;
  }

  startTimeout([int? milliseconds]) {
    var duration = milliseconds == null ? timeout : ms * milliseconds;
    return new Timer(duration, handleTimeout);
  }

  void handleTimeout() {
    _counter = 1;
  }
}

final backHandle = _BackHandle();