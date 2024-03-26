import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';

class SdkRowTileWidget extends StatelessWidget {
  const SdkRowTileWidget({
    super.key,
    required this.title1,
    required this.title2,
    required this.title3,
    required this.value1,
    required this.value2,
    required this.value3,
    required this.stats1,
    required this.stats2,
    required this.stats3,
  });

  final String title1, title2, title3;
  final String value1, value2, value3;
  final Map<String, String> stats1, stats2, stats3;

  @override
  Widget build(BuildContext context) {
    return KContainer(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      borderRadius: kradius16,
      border: Border.all(
        color: Color(0xffCCCCC9),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: _TextTileWidget(
              title: title1,
              value: value1,
              stats: stats1,
            ),
          ),
          Container(
            height: 34,
            width: 3,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17.85),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xffFFDF00),
                  Color(0xffF4C430),
                ],
              ),
            ),
          ),
          Expanded(
            child: _TextTileWidget(
              title: title2,
              value: value2,
              stats: stats2,
            ),
          ),
          Container(
            height: 34,
            width: 3,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17.85),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xffFFDF00),
                  Color(0xffF4C430),
                ],
              ),
            ),
          ),
          Expanded(
            child: _TextTileWidget(
              title: title3,
              value: value3,
              stats: stats3,
            ),
          ),
        ],
      ),
    );
  }
}

class _TextTileWidget extends StatelessWidget {
  const _TextTileWidget({
    required this.title,
    required this.value,
    required this.stats,
  });

  final String title, value;
  final Map<String, String> stats;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 4,
        horizontal: 10,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              color: kblack.withOpacity(0.28),
              fontWeight: FontWeight.w600,
              fontSize: 12,
              fontFamily: poppinsFont,
              letterSpacing: -0.4,
            ),
            textAlign: TextAlign.center,
          ),
          kheight8,
          Text(
            value,
            style: TextStyle(
              color: _checkColor(),
              fontWeight: FontWeight.w700,
              fontSize: 24,
              fontFamily: poppinsFont,
              letterSpacing: -0.2,
            ),
            textAlign: TextAlign.center,
          ),
          kheight8,
          Text(
            stats["category"]!.split(".").last.capitalizeFirst!,
            style: TextStyle(
              color: _checkColor(),
              // color: kblack,
              fontWeight: FontWeight.w600,
              fontSize: 12,
              fontFamily: poppinsFont,
              letterSpacing: -0.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _checkColor() {
    return stats["color"] == "orange"
        ? Colors.orange
        : stats["color"] == "green"
            ? Color(0xff08C10F)
            : stats["color"] == "blue"
                ? primaryBlue
                : Color(0xffEC3D3D);
  }
}
