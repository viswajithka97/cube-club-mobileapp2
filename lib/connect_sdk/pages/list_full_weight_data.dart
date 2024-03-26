import 'package:Dopamine.fit/connect_sdk/controller/connect_sdk_controller.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CompleteWeightDataPage extends StatelessWidget {
  const CompleteWeightDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor1,
      appBar: AppBar(
        title: Text(
          "Stats",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24,
            letterSpacing: -0.4,
            color: kblack,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: GetBuilder<ConnectSDKController>(
            id: "complete_weight_data",
            builder: (controller) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  kheight16,
                  Text(
                    "Weight Logs",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: kblack,
                      letterSpacing: -0.4,
                      fontFamily: poppinsFont,
                    ),
                  ),
                  kheight12,
                  controller.completeWeightData.isEmpty
                      ? SizedBox()
                      : ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final model = controller.completeWeightData[index];
                            return Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 20,
                              ),
                              decoration: BoxDecoration(
                                color: kwhite,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "${model.data!.weight}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 24,
                                          fontFamily: poppinsFont,
                                          letterSpacing: -0.2,
                                          color: kblack,
                                        ),
                                      ),
                                      Gap(2),
                                      Text(
                                        "kg",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                          fontFamily: poppinsFont,
                                          letterSpacing: -0.2,
                                          color: kblack,
                                        ),
                                      ),
                                    ],
                                  ),
                                  kheight8,
                                  Text(
                                    _formatApiDate(model.createdAt.toString()),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      fontFamily: poppinsFont,
                                      letterSpacing: -0.4,
                                      color: kblack.withOpacity(0.28),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => kheight4,
                          itemCount: controller.completeWeightData.length,
                        )
                ],
              );
            }),
      ),
    );
  }
}

String _formatApiDate(String apiDate) {
  // Parse the incoming date string.
  DateTime parsedDate = DateTime.parse(apiDate);

  // Create a DateFormat to output your desired format.
  // 'd' for day, 'MMMM' for full month, 'E' for abbreviated weekday.
  DateFormat outputFormat = DateFormat('d MMMM, EEE');

  // Format the parsed date.
  String formattedDate = outputFormat.format(parsedDate);

  return formattedDate;
}
