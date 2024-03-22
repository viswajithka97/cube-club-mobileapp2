import 'package:flutter/material.dart';

import '../../../core/constants.dart';
import 'weight_show_widget.dart';

class SDKDisableWidget extends StatelessWidget {
  const SDKDisableWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "No Active Devices",
          style: TextStyle(
            color: kblack.withOpacity(0.3),
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: -0.4,
          ),
        ),
        kheight4,
        WeightCountWidget(),
        kheight8,
        Text(
          "Kg",
          style: TextStyle(
            color: kwhite,
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: -0.4,
          ),
        ),
      ],
    );
  }
}
