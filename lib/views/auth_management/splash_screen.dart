
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/views/auth_management/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';

import '../../utils/image_utils.dart';
import '../home/home_screen.dart';
import '../walkthrough/walkthrough.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  Future<bool> _isFirstTime() async {
    final prefs = await SharedPreferences.getInstance();
    final isFirstTime = prefs.getBool('isFirstTime') ?? true;

    if (isFirstTime) {
      await prefs.setBool('isFirstTime', false);
    }
    return isFirstTime;
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async {
          model.getLaguageCode(context);

          Timer(Duration(seconds: 2), () async {
            model.navigationService.navigateToRemoveUntil(to: await _isFirstTime()
                ? const WalkthroughScreen()
                : model.prefViewModel.userDetail != null && model.prefViewModel.userDetail?.apiToken != ""
                ? const HomeScreen()
                : const LoginScreen());
          });
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return SafeArea(
            top: false,
            bottom: false,
            child: FutureBuilder<bool>(
              future: _isFirstTime(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(); // Show a loading spinner if necessary
                }
                final isFirstTime = snapshot.data ?? true;
                return Scaffold(
                  backgroundColor: ColorUtils.primaryColor,
                  body: Container(
                    width: double.infinity,
                    height: double.infinity,
                    child: Center(
                      child: Hero(
                        tag: "logo",
                        child: SvgPicture.asset(ImageUtils.moeenLogoWhite, height: 40.i),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        });
  }
}
