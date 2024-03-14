import 'package:Dopamine.fit/home_page/models/feed_model.dart';
import 'package:flutter/material.dart';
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
        _topSection(),
        kheight14,
      ],
    );
  }

  Row _topSection() {
    return Row(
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
                      model.firstName.toString(),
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
              model.category!,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
                letterSpacing: -0.2,
                color: primaryBlue,
              ),
            ),
          ),
        ),
        kwidth4,
        _OptionsMenu(),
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

class _OptionsMenu extends StatelessWidget {
  const _OptionsMenu();

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(12),
        bottomLeft: Radius.circular(12),
        bottomRight: Radius.circular(12),
      )),
      icon: const Icon(Icons.more_vert, color: kblack),
      onSelected: (item) {
        if (item == 1) {}
      },
      itemBuilder: (context) => [
        PopupMenuItem<int>(
          value: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Report',
                style: TextStyle(
                  color: Color(0xFFFF4040),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.32,
                ),
              ),
              kwidth5,
            ],
          ),
        ),
        PopupMenuItem<int>(
          value: 1,
          child: Text(
            "Log out",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.2,
              color: Color(0xffFC3939),
            ),
          ),
        ),
      ],
    );
  }
}
