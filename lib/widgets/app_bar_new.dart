// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/l10n/l10n.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/view_models/local_provider.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/widgets/modal_sheets/select_simple_string_sheet.dart';
import 'package:provider/provider.dart';
import 'package:stacked/stacked.dart';


class AppBarNew extends StatefulWidget {

  bool showBackButton;

  AppBarNew({super.key, this.showBackButton = false});

  @override
  State<AppBarNew> createState() => _AppBarNewState();
}

class _AppBarNewState extends State<AppBarNew> {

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
          return AppBar(
            elevation: 0,
            backgroundColor: ColorUtils.bgColor,
            automaticallyImplyLeading: false,
            title: Row(
              mainAxisAlignment: widget.showBackButton ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
              children: [

                if(widget.showBackButton)
                  FloatingActionButton.small(
                      onPressed: () => model.navigationService.navigateBack(),
                      elevation: 1,
                      backgroundColor: ColorUtils.white,
                      child: Icon(Icons.arrow_back_rounded),
                      shape: CircleBorder(),
                  ),

                InkWell(
                  onTap: (){
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: ColorUtils.transparent,
                      builder: (context) {
                        return SelectSimpleStringBottomSheet(
                          stringList: model.languageOptions,
                          selectedIndex: (int i) async {
                            Locale myLocale = Localizations.localeOf(context);
                            languageCode = myLocale.languageCode;

                            if (i == 0) {
                              Provider.of<LocaleProvider>(context,
                                  listen: false)
                                  .setLocale(L10n.all[0]);
                              await model.prefs.setInt("language", 0);
                            } else {
                              Provider.of<LocaleProvider>(context,
                                  listen: false)
                                  .setLocale(L10n.all[1]);
                              await model.prefs.setInt("language", 1);
                              model.notifyListeners();
                            }
                            model.notifyListeners();
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                        );
                      },
                    );
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      SvgPicture.asset(ImageUtils.languageIcon),

                      SizedBox(width: 2.w,),

                      Text(
                        // "English",
                        languageCode == "en" ? "English" : "عربي",
                        style: TextStyle(
                          fontSize: 2.2.t,
                          fontFamily: FontUtils.balooBhaiBold,
                          color: ColorUtils.secondaryColor,
                        ),
                      ),

                    ],
                  ),
                ),

              ],
            ),
          );
        });
  }
}
