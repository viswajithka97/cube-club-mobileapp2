import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/constants.dart';
import '../utils/common_widgets.dart';
import 'delete_account_form.dart';

class DeleteAccountPage extends StatefulWidget {
  const DeleteAccountPage({Key? key}) : super(key: key);

  @override
  State<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends State<DeleteAccountPage> {
  UserController userController = Get.find();
  String reason = "";

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kwhite,
      appBar: AppBar(
        // centerTitle: true,
        // shape: appbarShape,
        backgroundColor: kwhite,
        title: Text(
          "Delete Account",
          style: TextStyle(
            fontSize: 24,
            color: kblack,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: GestureDetector(
          onTap: () {
            Get.back(result: true);
          },
          child: Icon(Icons.arrow_back_ios, color: kblack),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(padding16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SizedBox(height: 10),
              Text(
                "Account deletion",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "You’re about to submit a request to \ndelete you Dopamine account. ",
                style: TextStyle(
                  fontSize: 18,
                  color: primaryBGCharcoal,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 30),
              Text(
                "Account deletion will discard",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              DeleteAccountInstructionsUI(
                title: "Your Digital profile",
              ),
              DeleteAccountInstructionsUI(
                title: "New business opportunities",
              ),
              DeleteAccountInstructionsUI(
                title: "All the business tools",
              ),
              DeleteAccountInstructionsUI(
                title: "and much more..",
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 25),
        child: SizedBox(
            child: PrimaryButton(
          isDark: true,
          title: 'Start account deletion',
          onTap: () {
            Get.to(() => const DeleteAccountStep2(),
                transition: Transition.cupertino);
          },
        )),
      ),
    );
  }
}

class DeleteAccountInstructionsUI extends StatelessWidget {
  final String title;
  const DeleteAccountInstructionsUI({Key? key, required this.title})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 8.0, bottom: 8, top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(right: 5, bottom: 8, top: 8),
            child: Icon(
              Icons.circle,
              size: 7,
              color: primaryBGCharcoal,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              color: primaryBGCharcoal,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
