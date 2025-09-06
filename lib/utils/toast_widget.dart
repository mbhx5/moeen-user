import 'package:flutter/material.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/widgets/text_widgets/textErrorLocalizationWidget.dart';
import 'package:toastification/toastification.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';

class Helpers {

  static showError(context, message) {
    return toastification.show(
      context: context,
      type: ToastificationType.error,
      style: ToastificationStyle.flatColored,
      foregroundColor: Colors.black,
      backgroundColor: Colors.white,
      showIcon: false,
      showProgressBar: false,
      closeOnClick: false,
      title: Text(
        'Failed',
        style: TextStyle(
            color: ColorUtils.secondaryColor,
            fontFamily: FontUtils.balooBhaiSemiBold,
            fontSize: 1.8.t
        ),
      ),
      description: Text(
        message,
        maxLines: 3,
        style: TextStyle(
            color: ColorUtils.darkGrayColor,
            fontFamily: FontUtils.balooBhaiRegular,
            fontSize: 1.8.t
        ),
      ),
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 5),
      borderRadius: BorderRadius.circular(8),
      boxShadow: lowModeShadow,
    );
  }

  static showErrorToast(context, message, languageCode) {
    return toastification.show(
        context: context,
        type: ToastificationType.error,
        style: ToastificationStyle.flatColored,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        title: Text(
          AppLocalizations.of(context)!.error,
        ),
        description: TextErrorLocalizationWidget(
          text: message,
          textAlign: TextAlign.left,
          color: Colors.black,
          fontFamily: FontUtils.balooBhaiRegular,
          fontWeight: FontWeight.w400,
          fontSize: 12,
        ),
        alignment: Alignment.topCenter,
        autoCloseDuration: const Duration(seconds: 4),
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: lowModeShadow,
        icon: const Icon(
          Icons.close,
          color: Colors.transparent,
        ),
        closeOnClick: true);
    // showToast(
    //   message,
    //   context: context,
    //   position: StyledToastPosition.top,
    //   textStyle: const TextStyle(
    //     color: Colors.white,
    //     fontWeight: FontWeight.w500,
    //     fontFamily: "Roboto",
    //     fontStyle: FontStyle.normal,
    //     fontSize: 16,
    //   ),
    //   backgroundColor: Colors.red[300],
    //   fullWidth: true,
    //   animDuration: const Duration(milliseconds: 500),
    //   duration: const Duration(seconds: 3),
    //   animationBuilder: (
    //     BuildContext context,
    //     AnimationController controller,
    //     Duration duration,
    //     Widget child,
    //   ) {
    //     return SlideTransition(
    //       position: getAnimation<Offset>(
    //           const Offset(3.0, 0.0), const Offset(0, 0), controller,
    //           curve: Curves.bounceIn),
    //       child: child,
    //     );
    //   },
    //   reverseAnimBuilder: (
    //     BuildContext context,
    //     AnimationController controller,
    //     Duration duration,
    //     Widget child,
    //   ) {
    //     return SlideTransition(
    //       position: getAnimation<Offset>(
    //           const Offset(0.0, 0.0), const Offset(-3.0, 0), controller,
    //           curve: Curves.bounceOut),
    //       child: child,
    //     );
    //   },
    // );
  }

  static showSuccessToast(context, message) {
    return toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.flatColored,
      foregroundColor: Colors.black,
      backgroundColor: Colors.white,
      title: Text(
        AppLocalizations.of(context)!.success,
      ),
      description: Text(message),
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 4),
      borderRadius: BorderRadius.circular(12.0),
      boxShadow: lowModeShadow,
    );
    // return showToast(
    //   message,
    //   context: context,
    //   position: StyledToastPosition.top,
    //   textStyle: const TextStyle(
    //     color: Colors.white,
    //     fontWeight: FontWeight.w500,
    //     fontFamily: "Roboto",
    //     fontStyle: FontStyle.normal,
    //     fontSize: 16,
    //   ),
    //   backgroundColor: const Color.fromARGB(255, 107, 219, 122),
    //   fullWidth: true,
    //   animDuration: const Duration(milliseconds: 500),
    //   duration: const Duration(seconds: 3),
    //   animationBuilder: (
    //     BuildContext context,
    //     AnimationController controller,
    //     Duration duration,
    //     Widget child,
    //   ) {
    //     return SlideTransition(
    //       position: getAnimation<Offset>(
    //           const Offset(3.0, 0.0), const Offset(0, 0), controller,
    //           curve: Curves.bounceIn),
    //       child: child,
    //     );
    //   },
    //   reverseAnimBuilder: (
    //     BuildContext context,
    //     AnimationController controller,
    //     Duration duration,
    //     Widget child,
    //   ) {
    //     return SlideTransition(
    //       position: getAnimation<Offset>(
    //           const Offset(0.0, 0.0), const Offset(-3.0, 0), controller,
    //           curve: Curves.bounceOut),
    //       child: child,
    //     );
    //   },
    // );
  }

  static showSuccess(context, title, message) {
    return toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.flatColored,
      foregroundColor: Colors.black,
      backgroundColor: Colors.white,
      showIcon: false,
      showProgressBar: false,
      closeOnClick: false,
      title: Text(
        title,
        style: TextStyle(
            color: ColorUtils.secondaryColor,
            fontFamily: FontUtils.balooBhaiSemiBold,
            fontSize: 1.8.t
        ),
      ),
      description: Text(
        message,
        maxLines: 3,
        style: TextStyle(
            color: ColorUtils.darkGrayColor,
            fontFamily: FontUtils.balooBhaiRegular,
            fontSize: 1.8.t
        ),
      ),
      alignment: Alignment.topCenter,
      autoCloseDuration: Duration(seconds: 5),
      borderRadius: BorderRadius.circular(8),
      boxShadow: lowModeShadow,
    );
  }

  static bool checkEmail(email) {
    return RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(email);
  }
}
