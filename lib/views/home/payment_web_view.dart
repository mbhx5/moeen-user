import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_svg/svg.dart';
import 'package:moeen_user/utils/api_url.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/toast_widget.dart';
import 'package:moeen_user/views/home/home_screen.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../app/locator.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';

class PaymentWebView extends StatefulWidget {
  final String token;
  final int amount;
  final String type;

  const PaymentWebView({super.key, required this.token, required this.amount, required this.type});

  @override
  State<PaymentWebView> createState() => _PaymentWebViewState();
}

class _PaymentWebViewState extends State<PaymentWebView> {
  InAppWebViewController? webViewController;
  bool isLoading = true;

  final String successUrlPart = "payment-success"; // change based on actual success URL

  @override
  Widget build(BuildContext context) {

    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async{
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Scaffold(
            appBar: PreferredSize(
                preferredSize: Size.fromHeight(kToolbarHeight + .5.h),
                child: AppBar(
                  elevation: 0,
                  backgroundColor: ColorUtils.bgColor,
                  automaticallyImplyLeading: false,
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      Text(
                        "Payment",
                        style: TextStyle(
                            color: ColorUtils.secondaryColor,
                            fontFamily: FontUtils.balooBhaiSemiBold,
                            fontSize: 2.5.t
                        ),
                      ),

                      InkWell(
                        onTap: (){
                          model.navigationService.navigateBack();
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            SvgPicture.asset(ImageUtils.backIcon),

                            Text(
                              "Back",
                              style: TextStyle(
                                fontSize: 2.1.t,
                                fontFamily: FontUtils.balooBhaiRegular,
                                color: ColorUtils.secondaryColor,
                              ),
                            )

                          ],
                        ),
                      ),

                    ],
                  ),
                )
            ),
            body: Stack(
              children: [
                InAppWebView(
                  initialUrlRequest: URLRequest(
                      url: WebUri("${ApiUrls.moamalatLink}?token=${widget.token}")
                  ),
                  initialOptions: InAppWebViewGroupOptions(
                    crossPlatform: InAppWebViewOptions(
                      javaScriptEnabled: true,
                    ),
                  ),
                  onWebViewCreated: (controller) {
                    webViewController = controller;
                    controller.addJavaScriptHandler(
                      handlerName: 'paymentResult',
                      callback: (args) {
                        final status = args[0];
                        final data = args[1];
                        print("✅ JS called paymentResult with: $status, $data");

                        if (status == "success") {
                          if(widget.type == "topup"){
                            Navigator.pop(context);
                            Navigator.pop(context);
                            Helpers.showSuccess(
                              StackedService.navigatorKey!.currentState!.context,
                              "Payment Successful!",
                              "Your wallet is credited with ${widget.amount/1000} LYD",
                            );
                            model.getWalletBalance();
                            model.getMyTransactions();
                          }
                          else{
                            model.navigationService.navigateToRemoveUntil(to: HomeScreen());
                            Helpers.showSuccess(
                              StackedService.navigatorKey!.currentState!.context,
                              "Payment Successful!",
                              "You've paid ${widget.amount/1000} LYD for this booking",
                            );
                            model.getWalletBalance();
                            model.getTaxiBookings();
                            model.getIndustrialBookings();
                          }
                        } else {
                          // Handle failure
                        }
                      },
                    );
                  },
                  onLoadStop: (controller, url) {
                    setState(() => isLoading = false);

                    print("❌ onLoadStop:");
                    if (url.toString().contains(successUrlPart)) {
                      // Navigator.pushReplacement(
                      //   context,
                      //   MaterialPageRoute(builder: (_) => PaymentSuccessScreen()),
                      // );
                    }
                  },
                  onLoadError: (controller, url, code, message) {
                    setState(() => isLoading = false);
                    print("❌ Error: $message");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Failed to load page")),
                    );
                  },
                ),
                if (isLoading)
                  const Center(child: CircularProgressIndicator()),
              ],
            ),
          );
        });
  }
}
