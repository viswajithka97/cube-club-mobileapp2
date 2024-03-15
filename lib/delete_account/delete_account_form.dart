import 'package:Dopamine.fit/utils/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/constants.dart';
import 'delete_account_step3.dart';

class DeleteAccountStep2 extends StatefulWidget {
  const DeleteAccountStep2({Key? key}) : super(key: key);

  @override
  State<DeleteAccountStep2> createState() => _DeleteAccountStep2State();
}

class _DeleteAccountStep2State extends State<DeleteAccountStep2> {
  String name = "";
  String mobile = "";
  final _formKey = GlobalKey<FormState>();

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
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                const Text(
                  "Submit your account details to \nproceed further",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                NewInputBoxWdiget(
                    bgColor: kwhite,
                    title: "Name",
                    onSaved: (e) {
                      setState(() {
                        name = e;
                      });
                    },
                    onChanged: (e) {
                      setState(() {
                        name = e;
                      });
                    },
                    hint: "Type here...",
                    type: InputType.text),
                const SizedBox(height: 20),
                NewInputBoxWdiget(
                  bgColor: kwhite,
                  title: "Phone",
                  type: InputType.number,
                  maxLength: 10,
                  onSaved: (e) {
                    setState(() {
                      mobile = e;
                    });
                  },
                  onChanged: (e) {
                    setState(() {
                      mobile = e;
                    });
                    if (mobile.length == 10) {
                      FocusScope.of(context).unfocus();
                    }
                  },
                  hint: "Type here...",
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
              if (_formKey.currentState!.validate()) {
                _formKey.currentState!.save();
                Get.to(
                    () => DeleteAccountStep3(
                          mobile: mobile,
                          name: name,
                        ),
                    transition: Transition.cupertino);
              }
            },
          )),
        ),
      ),
    );
  }
}
