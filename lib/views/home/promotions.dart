import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:stacked/stacked.dart';
import '../../app/locator.dart';
import '../../utils/api_url.dart';
import '../../utils/color_utils.dart';
import '../../utils/font_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/loader.dart';

class Promotions extends StatefulWidget {

  const Promotions({super.key});

  @override
  State<Promotions> createState() => _PromotionsState();
}

class _PromotionsState extends State<Promotions> {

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
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                //Promotions
                Row(
                    children: [

                      Text(
                        "Promotions",
                        style: TextStyle(
                            fontFamily: FontUtils.balooBhaiSemiBold,
                            fontSize: 2.t,
                            color: ColorUtils.secondaryColor
                        ),
                      ),
                    ],
                  ),

                SizedBox(height: 1.h),

                //Promotions
                SizedBox(
                    height: 15.h,
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.7,
                        child: CachedNetworkImage(
                          imageUrl: "${ApiUrls.image_base_url}/${model.promotion!.image}",
                          placeholder: (context, url) => Center(child: Loader()),
                          errorWidget: (context, url, error) => Icon(Icons.image_not_supported),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

              ],
            ),
          );
        });
  }
}
