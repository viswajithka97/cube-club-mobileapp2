import 'package:Dopamine.fit/home_page/models/feed_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../../../core/asset_images.dart';
import '../../../core/constants.dart';
import '../../../profile_page/pages/widgets/profile_picture_widget.dart';

class FeedUIWidget extends StatelessWidget {
  final FeedDataModel model;
  const FeedUIWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                ProfilePicWidget(
                  height: 48,
                  width: 48,
                  imageUrl: model.userProfileImg.toString(),
                  firstLetter: "",
                ),
                kwidth6,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          model.first_name.toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            letterSpacing: -0.4,
                            fontFamily: poppinsFont,
                            color: kblack,
                          ),
                        ),
                        kwidth4,
                        SvgPicture.asset(AssetImages.verified_icon_blue)
                      ],
                    ),
                    Gap(7),
                    Text(
                      formatCustomDate(model.postedAt!),
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 10,
                        letterSpacing: -0.2,
                        fontFamily: poppinsFont,
                        color: Color(0xff999997),
                      ),
                    )
                  ],
                ),
              ],
            ),
            // category and popup menu option widget

            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(35),
                color: Color(0xffE4F0FF),
              ),
              child: Center(
                child: Text(
                  model.qnaCategory!,
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            )
          ],
        ),
      ],
    );
  }

  String formatCustomDate(DateTime date) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime yesterday = today.subtract(Duration(days: 1));

    if (date.isAfter(yesterday)) {
      if (date.isAfter(today)) {
        // Date is today
        return 'Today at ${DateFormat('hh:mm a').format(date)}';
      } else {
        // Date is yesterday
        return 'Yesterday at ${DateFormat('hh:mm a').format(date)}';
      }
    } else {
      // Date is before yesterday
      return '${DateFormat('MMM d, hh:mm a').format(date)}';
    }
  }
}
