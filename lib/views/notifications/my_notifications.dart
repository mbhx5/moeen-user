import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:moeen_user/utils/image_utils.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/widgets/appbar_widget.dart';
import 'package:moeen_user/widgets/loader.dart';
import 'package:stacked/stacked.dart';
import '../../app/locator.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import '../../widgets/modal_sheets/NodataFound.dart';

class MyNotifications extends StatefulWidget {
  const MyNotifications({super.key});

  @override
  State<MyNotifications> createState() => _MyNotificationsState();
}

class _MyNotificationsState extends State<MyNotifications> with SingleTickerProviderStateMixin{

  RefreshController refreshController = RefreshController(initialRefresh: false);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async {
          await model.getNotifications();
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(8.h),
              child: Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: AppBarWidget(
                  text: AppLocalizations.of(context)!.notifications,
                ),
              ),
            ),
            body: model.notificationsLoading
                ? Loader()
                : model.notificationsList.isEmpty
                ? NoDataFound(height: 30.i)
                : Container(
              //height: screenHeight * 0.2, // Adjust height based on screen size
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: model.notificationsList.length,
                padding: EdgeInsets.only(top: 1.h, bottom: 1.h),
                itemBuilder: (context, index) {
                  var notification = model.notificationsList[index];

                  DateTime currentDate = DateFormat("dd MMM, yyyy").parse(DateFormat("dd MMM, yyyy").format(DateTime.now())) ;
                  // DateTime date1 = DateFormat("dd MMM, yyyy").parse(DateFormat("dd MMM, yyyy").format(documentSnapshot.data![index == 0 ? 0 : index-1].createdAt.toDate()));
                  DateTime date1 = DateFormat("dd MMM, yyyy").parse(DateFormat("dd MMM, yyyy").format(DateTime.parse(model.notificationsList[index == 0 ? 0 : index-1].date!)));
                  DateTime date2 = DateFormat("dd MMM, yyyy").parse(DateFormat("dd MMM, yyyy").format(DateTime.parse(notification.date!)));

                  return InkWell(
                    onTap: () {

                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        index == 0 ?
                        Container(
                          //margin: EdgeInsets.symmetric(vertical: 2.h),
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Text(
                            currentDate == date2 ? "Today" : DateFormat("MMMM dd, yyyy").format(DateTime.parse(notification.date!)),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: FontUtils.balooBhaijaanSemiBold,
                              fontSize: 2.2.t,
                              color: ColorUtils.secondaryColor,
                            ),
                          ),
                        ) :
                        date2.isBefore(date1) ?
                        Container(
                          padding: EdgeInsets.only(left: 4.w, right: 4.w, top: 1.h),
                          child: Text(
                            currentDate.difference(date2) >= Duration(hours: 24) && currentDate.difference(date2) < Duration(hours: 48) ?
                            "Yesterday" :
                            DateFormat("MMMM dd, yyyy").format(DateTime.parse(notification.date!)),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: FontUtils.balooBhaijaanSemiBold,
                              fontSize: 2.2.t,
                              color: ColorUtils.secondaryColor,
                            ),
                          ),
                        ) : Container(),

                        Card(
                          elevation: 20,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          color: Colors.white,
                          shadowColor: ColorUtils.white.withValues(alpha: .7),
                          margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [

                                Container(
                                  height: 12.i,
                                  width: 12.i,
                                  decoration: BoxDecoration(
                                      color: const Color(0xffE5FCF2),
                                      shape: BoxShape.circle),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      ImageUtils.genderIcon,
                                      colorFilter: ColorFilter.mode(
                                          ColorUtils.primaryColor,
                                          BlendMode.srcIn),
                                    ),
                                  ),
                                ),

                                SizedBox(width: 3.w,),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [

                                      Text(
                                        "${notification.title}",
                                        style: TextStyle(
                                            color: ColorUtils.secondaryColor,
                                            fontSize: 1.8.t,
                                            fontFamily: FontUtils.balooBhaijaanSemiBold
                                        ),
                                      ),

                                      SizedBox(height: .5.h),

                                      Text(
                                        "${notification.description}",
                                        style: TextStyle(
                                            color: ColorUtils.grayColor,
                                            fontSize: 1.6.t,
                                            fontFamily: FontUtils.balooBhaijaanRegular,
                                            height: 1
                                        ),
                                      ),

                                    ],
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  );
                },
                // separatorBuilder: (context, index) {
                //   return Container(
                //     height: 5,
                //     color: ColorUtils.dividerColor,
                //     width: double.infinity,
                //     //margin: EdgeInsets.symmetric(vertical: 1.5.h),
                //   );
                // },
              ),
            )
          );
        });
  }

  void onRefresh(MainViewModel model) async {
    SchedulerBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        refreshController.refreshCompleted();
      },
    );
  }
}
