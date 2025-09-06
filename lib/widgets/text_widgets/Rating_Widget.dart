import 'package:flutter/material.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:moeen_user/utils/font_utils.dart';
import 'package:moeen_user/widgets/text_widgets/text_widget.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';


class ratingBar extends StatelessWidget {
  final Color color;
  final String text;
  final Color color1;
  final String? name;
  final String? rating;

  const ratingBar(
      {super.key,
      required this.color,
      this.rating,
      required this.text,
      required this.color1,
      this.name});

  @override
  Widget build(BuildContext context) {
    double ratingDouble = double.tryParse(rating ?? '0.0') ?? 0.0;
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.94,
      child: Padding(
        padding: const EdgeInsets.only(left: 0, right: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TextWidget(
                //   text: name.toString(),
                //   fontSize: 12,
                //   color: ColorUtils.primaryColor,
                //   fontFamily: FontUtils.balooBhaijaanRegular,
                //   fontWeight: FontWeight.w600,
                // ),
                SizedBox(
                  height: 0.8.h,
                ),
                Row(
                  children: [
                    // Text(
                    //   rating.toString(),
                    //   style: TextStyle(
                    //     fontSize: 13,
                    //     color: ColorUtils.primaryColor,
                    //     fontFamily: FontUtils.balooBhaiRegular,
                    //     decoration: TextDecoration.underline,
                    //     decorationThickness:
                    //         2.0, // Set the thickness of the underline
                    //     fontWeight: FontWeight.w600,
                    //     decorationColor: ColorUtils.primaryColor,
                    //   ),
                    // ),
                    SizedBox(
                      width: 1.w,



                      
                    ),
                    // AbsorbPointer(
                    //   child: RatingBar.builder(
                    //     itemSize: 18.0,
                    //     initialRating: double.tryParse(rating ?? '0.0') ?? 0.0,
                    //     minRating: double.tryParse(rating ?? '0.0') ?? 0.0,
                    //     direction: Axis.horizontal,
                    //     allowHalfRating: true,
                    //     updateOnDrag: false,
                    //     itemCount: 4,
                    //     itemPadding: EdgeInsets.symmetric(horizontal: 1.0),
                    //     itemBuilder: (context, _) => Icon(
                    //       Icons.star,
                    //       color: ColorUtils.ratingbarcolor,
                    //       size: 1,
                    //     ),
                    //     onRatingUpdate: (rating) {
                    //       print(rating);
                    //     },
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
            const SizedBox(),
            Container(
              height: 3.h,
              decoration: BoxDecoration(
                  color: color1, borderRadius: BorderRadius.circular(6)),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                  ),
                  child: Center(
                    child: TextWidget(
                      text: text,
                      fontSize: 12,
                      color: color,
                      fontFamily: FontUtils.balooBhaijaanRegular,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
