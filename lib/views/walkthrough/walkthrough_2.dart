import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/views/walkthrough/walkthrough_3.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:stacked/stacked.dart';
import '../../utils/image_utils.dart';

class WalkthroughScreen_2 extends StatefulWidget {
  const WalkthroughScreen_2({super.key});

  @override
  State<WalkthroughScreen_2> createState() => _WalkthroughScreen_2State();
}

class _WalkthroughScreen_2State extends State<WalkthroughScreen_2> {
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
                // GestureDetector(
                //   onTap: () {
                //     Navigator.of(context).pop();
                //   },
                //   child: Container(
                //     height: 5.h,
                //     width: 10.w,
                //     decoration: BoxDecoration(
                //       shape: BoxShape.circle,
                //       color: Colors.white,
                //       boxShadow: [
                //         BoxShadow(
                //           color: Colors.grey.withOpacity(0.25),
                //           spreadRadius: 1,
                //           blurRadius: 2,
                //           offset:
                //               const Offset(1, 2), // changes position of shadow
                //         ),
                //       ],
                //     ),
                //     child: Padding(
                //       padding: const EdgeInsets.all(12.0),
                //       child: SvgPicture.asset(
                //         Assets.iconsArrowBackIcon,
                //         colorFilter: const ColorFilter.mode(
                //             Colors.black, BlendMode.srcIn),
                //       ),
                //     ),
                //   ),
                // ),

                // Full-screen background image
                Positioned.fill(
                  child: Image.asset(
                    ImageUtils.onboarding_2, // Replace with your actual image path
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
                Positioned(
                    top: 36,
                    left: 8,
                    child: ElevatedButton(
                        onPressed: () {
                          model.navigationService.navigateBack();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorUtils.primaryColor,
                          minimumSize: const Size(42, 42),
                          shape: CircleBorder(),

                          padding: EdgeInsets.all(12), // Button color
                        ),
                        child: SvgPicture.asset(
                          ImageUtils.iconsArrowBackIcon,
                          color: ColorUtils.white,
                        ))),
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
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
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
                        ],
                      ),

                      // Next button
                      ElevatedButton(
                        onPressed: () {
                          model.navigationService
                              .navigateTo(to: WalkthroughScreen_3());
                        },
                        style: ElevatedButton.styleFrom(
                          shape: CircleBorder(),
                          backgroundColor: ColorUtils.primaryColor,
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
