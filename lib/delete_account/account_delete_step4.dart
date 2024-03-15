import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/delete_account/account_deletion_final.dart';
import 'package:Dopamine.fit/utils/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/constants.dart';

class AccountDeleteStep4 extends StatefulWidget {
  final String name, mobile, description, reason;
  const AccountDeleteStep4(
      {Key? key,
      required this.mobile,
      required this.name,
      required this.description,
      required this.reason})
      : super(key: key);

  @override
  State<AccountDeleteStep4> createState() => _AccountDeleteStep4State();
}

class _AccountDeleteStep4State extends State<AccountDeleteStep4> {
  String accountDeleteText = "";
  UserController userController = Get.find();

  final _formKey4 = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: Scaffold(
        backgroundColor: kwhite,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: arrowBackNew(
            ontap: () => Get.back(result: true),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(padding16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "You’re about to delete your account",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "All data & features associated with your account \n(Digital profile, business tools, customer information etc.) will be parmanently deleted in \n14 days. The information can’t be recovered once the account deleted.",
                  style: TextStyle(
                    fontSize: 17,
                    color: primaryBGCharcoal,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Type  ‘CONFIRM’  as it is",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 10),
                Form(
                  key: _formKey4,
                  child: NewInputBoxWdiget(
                    bgColor: kwhite,
                    title: "",
                    onSaved: (e) {
                      setState(() {
                        accountDeleteText = e;
                      });
                    },
                    onChanged: (e) {
                      setState(() {
                        accountDeleteText = e;
                      });
                    },
                    hint: "Type here...",
                    type: InputType.text,
                  ),
                ),
                const SizedBox(height: 40),
                InkWell(
                  onTap: () {
                    if (_formKey4.currentState!.validate()) {
                      _formKey4.currentState!.save();
                      if (accountDeleteText == "CONFIRM") {
                        var payload = {
                          "user_id": userController.user.value.userId,
                          "api_name": "deleteUserAccount",
                          "reason": widget.reason,
                          "description": widget.description
                        };
                        userController.deleteUserAccount(payload).then((value) {
                          Get.offAll(() => const AccountDeletetionFinal(),
                              transition: Transition.cupertino);
                        });
                      } else {
                        showDialog(
                          context: Get.context!,
                          builder: (BuildContext context) {
                            return WarningDialog(
                              description:
                                  "Your inputs dosen't match with \nspecial letters",
                              btnTitle: 'Okay',
                              onTap: () {
                                Get.back();
                              },
                            );
                          },
                        );
                      }
                    } else {
                      showDialog(
                        context: Get.context!,
                        builder: (BuildContext context) {
                          return WarningDialog(
                            description: "Enter special letter correnctly",
                            btnTitle: 'Okay',
                            onTap: () {
                              Get.back();
                            },
                          );
                        },
                      );
                    }
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 55,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: kwhite,
                      borderRadius:
                          BorderRadius.circular(defaultBorderRadius / 1.2),
                      boxShadow: [
                        BoxShadow(
                          color: kblack.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 5,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      "Confirm",
                      style:
                          Theme.of(context).textTheme.displayMedium!.copyWith(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                PrimaryButton(
                  isDark: true,
                  title: 'Cancel',
                  onTap: () {
                    Get.back();
                    // Get.back();
                    // Get.back();
                    // Get.back();
                    // Get.to(() => const DeleteAccountStep2(),
                    //     transition: Transition.rightToLeft);
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
