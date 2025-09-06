
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:stacked/stacked.dart';
import '../../app/locator.dart';
import '../../utils/api_url.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/loader.dart';

class NearbyServices extends StatefulWidget {

  const NearbyServices({super.key});

  @override
  State<NearbyServices> createState() => _NearbyServicesState();
}

class _NearbyServicesState extends State<NearbyServices> {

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
        onViewModelReady: (model) async {
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              //Nearby Services
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Row(
                    children: [

                      Text(
                        "Nearby Services",
                        style: TextStyle(
                            fontFamily: FontUtils.balooBhaiSemiBold,
                            fontSize: 2.t,
                            color: ColorUtils.secondaryColor
                        ),
                      ),
                    ],
                  ),
              ),

              SizedBox(height: 1.h),

              //Nearby Services
              SizedBox(
                  height: 24.h,
                  child: MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: model.nearbyServices.length,
                      separatorBuilder: (context, index) => SizedBox(width: 3.w),
                      itemBuilder: (context, index) {
                        final item = model.nearbyServices[index];
                        final isFirst = index == 0;
                        final isLast = index == model.nearbyServices.length - 1;

                        return Padding(
                          padding: EdgeInsets.only(
                            left: isFirst ? 4.w : 0.0,   // Add space on the left of the first item
                            right: isLast ? 4.w : 0.0,   // Add space on the right of the last item
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.35,
                              height: 25.h,
                              child: Stack(
                                children: [

                                  SizedBox(
                                    width: MediaQuery.of(context).size.width * 0.35,
                                    height: 25.h,
                                    child: CachedNetworkImage(
                                      imageUrl: "${ApiUrls.image_base_url}/${item.image}",
                                      placeholder: (context, url) => Center(child: Loader()),
                                      errorWidget: (context, url, error) => Icon(Icons.image_not_supported),
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  Container(
                                    width: MediaQuery.of(context).size.width * 0.35,
                                    height: 25.h,
                                    padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 3.h),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          ColorUtils.transparent,
                                          Color(0xFF001D63), // Deep blue
                                        ],
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [

                                        Text(
                                          "${item.name}",
                                          style: TextStyle(
                                            color: ColorUtils.white,
                                            fontSize: 1.5.t,
                                            fontFamily: FontUtils.balooBhaiSemiBold
                                          ),
                                        ),

                                        SizedBox(height: .5.t),

                                        Text(
                                          "${item.description}",
                                          style: TextStyle(
                                              color: ColorUtils.white,
                                              fontSize: 1.4.t,
                                              fontFamily: FontUtils.balooBhaiRegular
                                          ),
                                        ),

                                        Text(
                                          "10 min from you",
                                          style: TextStyle(
                                              color: ColorUtils.white,
                                              fontSize: 1.4.t,
                                              fontFamily: FontUtils.balooBhaiRegular
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),


                                ],
                              )
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

            ],
          );
        });
  }
}
