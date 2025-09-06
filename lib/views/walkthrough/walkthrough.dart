import 'package:flutter/material.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/views/walkthrough/walkthrough_2.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:stacked/stacked.dart';

class WalkthroughScreen extends StatefulWidget {
  const WalkthroughScreen({super.key});

  @override
  State<WalkthroughScreen> createState() => _WalkthroughScreenState();
}

class _WalkthroughScreenState extends State<WalkthroughScreen> {
  PageController pageController = PageController(initialPage: 0);

  String languageCode = "en";

  @override
  void didChangeDependencies() {
    Locale myLocale = Localizations.localeOf(context);
    print('my locale $myLocale');
    languageCode = myLocale.languageCode;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      onViewModelReady: (model) {},
      viewModelBuilder: () => locator<MainViewModel>(),
      disposeViewModel: false,
      builder: (context, model, child) {
        return Container(
          height: 100.h,
          color: ColorUtils.darkGreenColor,
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            // appBar: PreferredSize(
            //   preferredSize: Size.fromHeight(8.h),
            //   child: Padding(
            //     padding: EdgeInsets.only(top: 4.h),
            //     child: const AppBarWidget(
            //       text: "",
            //     ),
            //   ),
            // ),
            body: Stack(
              children: [
                // Full-screen background image
                Positioned.fill(
                  child: Image.asset(
                    ImageUtils.onboarding_1, // Replace with your actual image path
                    fit: BoxFit.cover,
                  ),
                ),

                // Bottom gradient overlay
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 200, // Adjust height as needed
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.6),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ),

                // Centered text
                Positioned(
                  bottom: 90, // Adjust the position as needed
                  left: 12,
                  right: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Use your travel time smart',
                        style: TextStyle(
                          fontSize: 20,
                          color: ColorUtils.SplashtextColor,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8),
                      TextWidget(
                        text: "Make the most of your travel time by",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: ColorUtils.white,
                      ),
                      TextWidget(
                        text: "combining productivity and relaxation for a",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: ColorUtils.white,
                      ),
                      TextWidget(
                        text: "balanced journey!",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: ColorUtils.white,
                      ),
                    ],
                  ),
                ),

                // Bottom navigation indicators and next button
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Dot indicators
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            margin: EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: ColorUtils.SplashtextColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 8,
                            height: 8,
                            margin: EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.5),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 8,
                            height: 8,
                            margin: EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.5),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),

                      // Next button
                      ElevatedButton(
                        onPressed: () {
                          model.navigationService
                              .navigateTo(to: WalkthroughScreen_2());
                        },
                        style: ElevatedButton.styleFrom(
                          shape: CircleBorder(), backgroundColor: ColorUtils.primaryColor,
                          padding: EdgeInsets.all(12), // Button color
                        ),
                        child: Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
