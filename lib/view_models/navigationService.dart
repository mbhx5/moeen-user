// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:page_transition/page_transition.dart';
import 'package:stacked_services/stacked_services.dart';

class NavigationViewModel {
  void navigateTo({required Widget to}) {
    // Navigator.of(StackedService.navigatorKey!.currentState!.context).push(MaterialPageRoute(builder: (context) => to));
    StackedService.navigatorKey!.currentState!.push(PageTransition(child: to, type: PageTransitionType.fade));
  }

  void navigateToPushReplacement({required Widget to}) {
    StackedService.navigatorKey!.currentState!.pushReplacement(PageTransition(child: to, type: PageTransitionType.fade));
  }

  void navigateToRemoveUntil({required Widget to}) {
    StackedService.navigatorKey!.currentState!.pushAndRemoveUntil(
        PageTransition(child: to, type: PageTransitionType.fade),
        (Route<dynamic> route) => false);
  }

  void navigateBack() {
    if (StackedService.navigatorKey!.currentState!.canPop()) {
      StackedService.navigatorKey!.currentState!.pop();
    } else {
      SystemNavigator.pop();
    }
  }
}
