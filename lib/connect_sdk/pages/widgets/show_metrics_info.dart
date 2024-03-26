import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';

openMetricsInfoSheet(
  BuildContext context,
) {
  Get.bottomSheet(
    backgroundColor: kwhite,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(8),
        topRight: Radius.circular(8),
      ),
    ),
    SizedBox(
      height: Get.height / 1.2,
      child: Column(
        children: [
          kheight10,
          Container(
            width: 32,
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color(0xffbdbfc1),
            ),
          ),
          kheight30,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  "Data Breakdown",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                    letterSpacing: -0.2,
                    color: kblack,
                    fontFamily: poppinsFont,
                  ),
                ),
              ),
              kheight16,
              SizedBox(
                height: Get.height / 1.6,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  // shrinkWrap: true,

                  itemBuilder: (context, index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          healthMetrics[index]["name"]!,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            letterSpacing: -0.4,
                            color: kblack,
                            fontFamily: poppinsFont,
                          ),
                        ),
                        kheight8,
                        Text(
                          healthMetrics[index]["description"]!,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            letterSpacing: -0.4,
                            color: Color(0xff999997),
                            fontFamily: poppinsFont,
                          ),
                        ),
                      ],
                    );
                  },
                  separatorBuilder: (context, index) => kheight8,
                  itemCount: healthMetrics.length,
                ),
              ),
              kheight30,
            ],
          )
        ],
      ),
    ),
  );
}

final List<Map<String, String>> healthMetrics = [
  {
    'name': 'BMI',
    'description': 'A measure of body fat based on height and weight.'
  },
  {
    'name': 'Fat %',
    'description': 'Percentage of body weight that is composed of fat tissue.'
  },
  {
    'name': 'Muscle %',
    'description':
        'Percentage of body weight that is composed of muscle tissue.'
  },
  {
    'name': 'Visceral Fat',
    'description': 'Fat that surrounds vital organs in the abdominal cavity.'
  },
  {'name': 'Bone Mass', 'description': 'The total weight of bone in the body.'},
  {
    'name': 'Body Water %',
    'description': 'Percentage of total body weight that is water.'
  },
  {
    'name': 'BMR (Basal Metabolic Rate)',
    'description': 'The number of calories your body needs to function at rest.'
  },
  {
    'name': 'Protein %',
    'description':
        'Percentage of total body weight that is composed of protein.'
  },
  {
    'name': 'Lean Body Mass',
    'description': 'Total weight of the body minus the weight of fat.'
  },
  {
    'name': 'Body Age',
    'description':
        'Estimated age of your body based on various health factors and lifestyle choices.'
  },
];
