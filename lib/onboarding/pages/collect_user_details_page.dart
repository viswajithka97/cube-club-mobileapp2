import 'dart:developer';

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../controllers/user_controller.dart';
import '../../core/constants.dart';
import '../../utils/common_widgets.dart';
import 'add_interests_page.dart';

class CollectUserDetailsPage extends StatefulWidget {
  const CollectUserDetailsPage({super.key});

  @override
  State<CollectUserDetailsPage> createState() => _CollectUserDetailsPageState();
}

class _CollectUserDetailsPageState extends State<CollectUserDetailsPage> {
  final userController = Get.find<UserController>();
  final formKey = GlobalKey<FormState>();

  final genderList = [
    "Female",
    "Male",
    "Others",
    "Prefer not to say",
  ];

  String gender = "";
  String dob = "";
  String height = "";
  String weight = "";
  List<DropdownMenuItem<String>> getHeightDropdownItems() {
    List<DropdownMenuItem<String>> dropdownItems = [];
    for (int i = 100; i <= 220; i++) {
      dropdownItems.add(DropdownMenuItem(
        value: "$i",
        child: Text('$i cm'),
      ));
    }
    return dropdownItems;
  }

  List<DropdownMenuItem<String>> getWeightDropdownItems() {
    List<DropdownMenuItem<String>> dropdownItems = [];
    for (int i = 30; i <= 200; i++) {
      dropdownItems.add(DropdownMenuItem(
        value: i.toString(),
        child: Text('$i kg'),
      ));
    }
    return dropdownItems;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(
              child: Form(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    kheight30,
                    const Text(
                      "Your details",
                      style: TextStyle(
                        color: primaryTextColor,
                        fontFamily: "poppins",
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                        fontSize: 24,
                      ),
                    ),
                    kheight4,
                    Text(
                      "What are you known as?",
                      style: TextStyle(
                        color: primaryTextGrey,
                        fontWeight: FontWeight.w500,
                        fontFamily: "poppins",
                        letterSpacing: -0.2,
                        fontSize: 12,
                      ),
                    ),
                    kheight10,
                    // profile image upload widget
                    _ProfileImageUploadWidget(),

                    kheight16,

                    SizedBox(
                      height: 62,
                      child: Row(
                        children: [
                          Expanded(
                            child: NewDatePicker(
                              isEndDateRequired: true,
                              onSaved: (value) {
                                setState(() {
                                  dob = value;
                                });
                              },
                              title: "DOB",
                            ),
                          ),
                          kwidth10,
                          Expanded(
                            child: CommonDropDownWidget(
                              title: "Gender",
                              hint: "Select Here",
                              isRequired: true,
                              onChanged: (value) {
                                setState(() {
                                  gender = value!;
                                });
                              },
                              items: genderList
                                  .map<DropdownMenuItem<String>>((model) {
                                return DropdownMenuItem<String>(
                                  value: model.toString(),
                                  child: Text(
                                    model.toString(),
                                    style: const TextStyle(
                                      color: Color(0xFF0A0A0A),
                                      fontSize: 14,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600,
                                      height: 0,
                                    ),
                                  ),
                                  onTap: () {
                                    setState(() {
                                      gender = model;
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    kheight16,
                    SizedBox(
                      height: 62,
                      child: Row(
                        children: [
                          Expanded(
                            child: CommonDropDownWidget(
                              isRequired: true,
                              title: "Height",
                              hint: "Select Here",
                              onChanged: (value) {
                                setState(() {
                                  height = value!;
                                });
                              },
                              items: getHeightDropdownItems(),
                            ),
                          ),
                          kwidth16,
                          Expanded(
                            child: CommonDropDownWidget(
                              isRequired: true,
                              title: "Weight",
                              hint: "Select Here",
                              onChanged: (value) {
                                setState(() {
                                  weight = value!;
                                });
                              },
                              items: getWeightDropdownItems(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    kheight20,
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: PrimaryButton(
            title: "Next",
            onTap: () {
              if (formKey.currentState!.validate()) {
                var payload = {
                  "user_id": userController.user.value.userId,
                  "type": "customer",
                  "api_name": "editProfile",
                  "dob": dob,
                  "gender": gender,
                  "height": height,
                  "weight": weight,
                };

                log(payload.toString());
                userController.addUserDetails(payload);

                Get.off(
                  () => const AddInterestsPage(),
                  transition: Transition.cupertino,
                );
              }
            },
          ),
        ),
      ),
    );
  }
}

class _ProfileImageUploadWidget extends StatelessWidget {
  _ProfileImageUploadWidget();
  final userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        userController.uploadProfilePic();
      },
      child: Container(
        height: 100,
        width: 100,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Obx(
              () => userController.profileUrl.value.isNotEmpty
                  ? Container(
                      height: 72,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(userController.profileUrl.value),
                        ),
                        shape: BoxShape.circle,
                      ),
                    )
                  : Image.asset(
                      AssetImages.profilePlaceHolder,
                      height: 72,
                    ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Container(
                margin: const EdgeInsets.only(bottom: 10, right: 8),
                decoration: const BoxDecoration(
                  color: kwhite,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(6),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xffD0E0FF),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: SvgPicture.asset(AssetImages.editIcon),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
