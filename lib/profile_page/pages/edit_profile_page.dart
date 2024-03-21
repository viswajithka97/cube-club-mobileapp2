import 'dart:developer';

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../controllers/user_controller.dart';
import '../../core/constants.dart';
import '../../utils/common_widgets.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final userController = Get.find<UserController>();
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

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
  void initState() {
    super.initState();
    addValues();
  }

  addValues() {
    setState(() {
      nameController.text = userController.user.value.firstName!;
      weight = userController.user.value.weight!.toString();
      dob = userController.user.value.dob!;
      height = userController.user.value.height!.toString();
      gender = userController.user.value.gender!.capitalize!;
      log(gender);
      log(height);
      log(weight);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Edit Profile",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 24,
              letterSpacing: -0.4,
              color: kblack,
            ),
          ),
        ),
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

                    // profile image upload widget

                    _ProfileImageUploadWidget(
                      isEdit: true,
                    ),

                    kheight16,

                    CommmonFormFieldWidget(
                      controller: nameController,
                      title: "Full Name",
                      hint: "Type your name here",
                    ),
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
                              value: gender,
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
                              value: height,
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
                              value: weight,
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
                  "first_name": nameController.text.toString()
                };

                log(payload.toString());
                userController.addUserDetails(payload);

                // Get.off(
                //   () => const AddInterestsPage(),
                //   transition: Transition.cupertino,
                // );
              }
            },
          ),
        ),
      ),
    );
  }
}

class _ProfileImageUploadWidget extends StatelessWidget {
  _ProfileImageUploadWidget({this.isEdit = false});
  final userController = Get.find<UserController>();
  final bool isEdit;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        userController.uploadProfilePic();
      },
      child: Container(
        height: 120,
        width: 120,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Obx(
              () => userController.profileUrl.value.isNotEmpty
                  ? Container(
                      height: 100,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(userController.profileUrl.value),
                          fit: BoxFit.cover,
                        ),
                        shape: BoxShape.circle,
                      ),
                    )
                  : isEdit
                      ? userController.user.value.userProfileImage != null &&
                              userController
                                  .user.value.userProfileImage!.isNotEmpty
                          ? Container(
                              height: 100,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(userController
                                      .user.value.userProfileImage!),
                                  fit: BoxFit.cover,
                                  alignment: Alignment.center,
                                ),
                                shape: BoxShape.circle,
                              ),
                            )
                          : Image.asset(
                              AssetImages.profilePlaceHolder,
                              height: 72,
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
