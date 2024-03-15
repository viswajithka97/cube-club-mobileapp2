// ignore_for_file: deprecated_member_us, deprecated_member_use
import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/root_page/pages/root_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/constants.dart';
import '../utils/common_widgets.dart';
import 'controller/delete_user_controller.dart';

class AccountDeletetionFinal extends StatefulWidget {
  const AccountDeletetionFinal({
    Key? key,
    this.userId = 0,
  }) : super(key: key);

  final int userId;

  @override
  State<AccountDeletetionFinal> createState() => _AccountDeletetionFinalState();
}

class _AccountDeletetionFinalState extends State<AccountDeletetionFinal> {
  final deleteAccountController = Get.put(DeleteUserController());
  final userController = Get.find<UserController>();

  @override
  void initState() {
    super.initState();

    // userController.getUserDetails(
    //     expertUserId: widget.userId == 0
    //         ? userController.user.value.userId!
    //         : widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryBGGreyNew,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        toolbarHeight: 20,
        actions: [
          PopupMenuButton<int>(
            constraints: BoxConstraints(maxWidth: 200),
            icon: const Icon(
              Icons.more_vert_rounded,
              color: kblack,
            ),
            padding: const EdgeInsets.all(0),
            color: kwhite,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(10.0),
              ),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 1,
                textStyle: style14Blackw400,
                child: Text('Contact Us'),
              ),
              const PopupMenuItem(
                value: 2,
                textStyle: style14Blackw400,
                child: Text('Logout'),
              ),
            ],
            onSelected: (value) {
              if (value == 1) {
                launchEmail();
              } else if (value == 2) {
                userController.logOutFun();
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(padding16),
          child: Center(
            child: GetBuilder<UserController>(builder: (controller) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 300),
                  SvgPicture.asset("images/accountdelete.svg"),
                  const SizedBox(height: 40),
                  Text(
                    userController.user.value.status == "requested"
                        ? "Your deletion request has been sent"
                        : "You’re about to delete your account",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  Text(
                    userController.user.value.status == "requested"
                        ? "Once request is approved, you will have 30 days to cancel your deletion request, if you don't want to lose any account data."
                        : "You have 30 days to cancel your \ndeletion request, if you don’t want to \nlose any account data.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      color: primaryBGCharcoal,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            }),
          ),
        ),
      ),
      bottomNavigationBar: GetBuilder<UserController>(builder: (controller) {
        return userController.user.value.status == "requested"
            ? SizedBox()
            : Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 25),
                child: PrimaryButton(
                    isDark: false,
                    title: "Restore",
                    onTap: () {
                      print("hihi" + widget.userId.toString());
                      print("id" + userController.user.value.userId.toString());
                      deleteAccountController
                          .restoreUserAccount(
                              userId: widget.userId == 0
                                  ? userController.user.value.userId!
                                  : widget.userId)
                          .then((value) async {
                        print("message" + value["data"]["token"].toString());
                        GetStorage storage = GetStorage();
                        storage.write("jwt", value['data']['token']);
                        storage.write('user_id',
                            userController.user.value.userId ?? widget.userId);

                        storage.write('isLoggedin', true);

                        storage.write('lastLogin', "customer");

                        await userController.getUserDetails();
                        Get.offAll(() => RootPage());
                      });
                    }),
              );
      }),
    );
  }

  void launchEmail() async {
    String uri = 'mailto:support@dopamine.fit';
    if (await canLaunch(uri)) {
      await launch(uri);
    } else {
      print("No email client found $uri");
    }
  }
}
