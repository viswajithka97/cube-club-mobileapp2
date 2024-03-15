import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/constants.dart';
import '../utils/common_widgets.dart';
import 'account_delete_step4.dart';

class DeleteAccountStep3 extends StatefulWidget {
  final String name, mobile;
  const DeleteAccountStep3({Key? key, required this.mobile, required this.name})
      : super(key: key);

  @override
  State<DeleteAccountStep3> createState() => _DeleteAccountStep3State();
}

class _DeleteAccountStep3State extends State<DeleteAccountStep3> {
  final _formKey2 = GlobalKey<FormState>();
  String reason = "";
  String description = "";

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
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(padding16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Why you are deleting your account?",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                RadioListTile(
                  activeColor: primaryBGBlack,
                  title: const Text(
                    "I don’t need it anymore",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  value: "I don’t need it anymore",
                  groupValue: reason,
                  onChanged: (value) {
                    setState(() {
                      reason = value.toString();
                    });
                  },
                ),
                RadioListTile(
                  activeColor: primaryBGBlack,
                  title: const Text(
                    "I have another account",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  value: "I have another account",
                  groupValue: reason,
                  onChanged: (value) {
                    setState(() {
                      reason = value.toString();
                    });
                  },
                ),
                RadioListTile(
                  activeColor: primaryBGBlack,
                  title: const Text(
                    "The app is not working properly",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  value: "The app is not working properly",
                  groupValue: reason,
                  onChanged: (value) {
                    setState(() {
                      reason = value.toString();
                    });
                  },
                ),
                RadioListTile(
                  activeColor: primaryBGBlack,
                  title: const Text(
                    "I’m shutting my business",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  value: "I’m shutting my business",
                  groupValue: reason,
                  onChanged: (value) {
                    setState(() {
                      reason = value.toString();
                    });
                  },
                ),
                RadioListTile(
                  activeColor: primaryBGBlack,
                  title: const Text(
                    "Other",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  value: "Other",
                  groupValue: reason,
                  onChanged: (value) {
                    setState(() {
                      reason = value.toString();
                    });
                  },
                ),
                const SizedBox(height: 20),
                const Text(
                  "Describe your issue (optional)",
                  style: TextStyle(
                    fontSize: 17,
                    color: primaryBGCharcoal,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 20),
                Form(
                  key: _formKey2,
                  child: TextFormField(
                    autofocus: false,
                    minLines: 8,
                    maxLines: 9,
                    onChanged: (String? value) {
                      setState(() {
                        description = value.toString();
                      });
                    },
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintStyle: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade500,
                        fontWeight: FontWeight.w400,
                      ),
                      filled: true,
                      fillColor: kwhite,
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          width: 1,
                          color: primaryColor.withOpacity(0.4),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: primaryLightCharcoalColor.withOpacity(0.1),
                          width: 1.0,
                        ),
                      ),
                      hintText: "Type here...",
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 25),
          child: SizedBox(
              child: PrimaryButton(
            isDark: true,
            title: 'Start Account Deletion',
            onTap: () {
              if (reason == "") {
                showDialog(
                  context: Get.context!,
                  builder: (BuildContext context) {
                    return WarningDialog(
                      description: "Select one reason",
                      btnTitle: 'Okay',
                      onTap: () {
                        Get.back();
                      },
                    );
                  },
                );
              } else {
                if (_formKey2.currentState!.validate()) {
                  _formKey2.currentState!.save();

                  Get.to(
                      () => AccountDeleteStep4(
                            mobile: widget.mobile,
                            name: widget.name,
                            description: description,
                            reason: reason,
                          ),
                      transition: Transition.rightToLeft);
                }
              }
            },
          )),
        ),
      ),
    );
  }
}
