import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:Dopamine.fit/delete_account/delete_account-step1.dart';
import 'package:Dopamine.fit/utils/common_widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor1,
      appBar: AppBar(
        title: Text(
          "Settings",
          style: TextStyle(
            color: kblack,
            fontWeight: FontWeight.w700,
            fontSize: 24,
            letterSpacing: -0.4,
            fontFamily: poppinsFont,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // _PersonalizationWidget(),
            Gap(18),
            _appAboutWidget(context),
            Gap(18),
            KContainer(
              ontap: () {
                Get.to(() => DeleteAccountPage(),
                    transition: Transition.cupertino);
              },
              padding: const EdgeInsets.all(12.0),
              borderRadius: kradius8,
              color: kwhite,
              child: Row(
                children: [
                  SvgPicture.asset(AssetImages.delete_account_icon),
                  Gap(4),
                  Text(
                    "Delete Account",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Color(0xffFB5C58),
                      letterSpacing: -0.2,
                      fontFamily: poppinsFont,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  KContainer _appAboutWidget(BuildContext context) {
    return KContainer(
      padding: const EdgeInsets.all(12.0),
      borderRadius: kradius8,
      color: kwhite,
      width: Get.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              _showAboutDialog(context);
            },
            child: Container(
              padding: EdgeInsets.only(top: 10, bottom: 10, right: 10),
              child: Text(
                "About",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: kblack,
                  letterSpacing: -0.2,
                  fontFamily: poppinsFont,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              launchUrl(Uri.parse('https://dopamine.fit/privacy'));
            },
            child: Container(
              padding: EdgeInsets.only(top: 10, bottom: 10, right: 10),
              child: Text(
                "Privacy Policy",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: kblack,
                  letterSpacing: -0.2,
                  fontFamily: poppinsFont,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<dynamic> _showAboutDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                20.0,
              ),
            ), //this right here
            child: SizedBox(
              height: 256,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AssetImages.cubeLogoSvg,
                          height: 50,
                        ),
                        kwidth15,
                        const Text(
                          'Cube Club',
                          style: TextStyle(
                            fontSize: 24,
                            color: kblack,
                          ),
                        )
                      ],
                    ),
                    kheight10,
                    // Text(appVersion),
                    kheight20,
                    InkWell(
                      onTap: () {
                        launchUrl(Uri.parse('https://dopamine.fit/privacy'));
                      },
                      child: const Text(
                        ' Privacy policy',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: kblack),
                      ),
                    ),
                    kheight10,
                    InkWell(
                      onTap: () {
                        launchUrl(Uri.parse('https://dopamine.fit/terms'));
                      },
                      child: const Text(
                        'Terms & conditions ',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: kblack),
                      ),
                    ),
                    kheight30,
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        side: const BorderSide(
                          width: 1.0,
                          color: kblack,
                        ),
                      ),
                      onPressed: () {
                        Get.back(result: true);
                      },
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          color: kblack,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}

class _PersonalizationWidget extends StatelessWidget {
  const _PersonalizationWidget();

  @override
  Widget build(BuildContext context) {
    return KContainer(
      padding: const EdgeInsets.all(12.0),
      borderRadius: kradius8,
      color: kwhite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Personalizations",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
              color: kblack.withOpacity(0.25),
              letterSpacing: -0.2,
              fontFamily: poppinsFont,
            ),
          ),
          kheight12,
          _SettingEnable(
            title: "All notifications",
            onChanged: (value) {},
          ),
          kheight12,
          _SettingEnable(
            title: "Mute Host",
            onChanged: (value) {},
          ),
          kheight12,
          _SettingEnable(
            title: "Mute Club",
            onChanged: (value) {},
          ),
        ],
      ),
    );
  }
}

class _SettingEnable extends StatelessWidget {
  final String title;
  final Function(bool) onChanged;
  const _SettingEnable({
    required this.title,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: kblack,
            letterSpacing: -0.2,
            fontFamily: poppinsFont,
          ),
        ),
        Transform.scale(
          scale: 0.8,
          child: CupertinoSwitch(
            value: true,
            offLabelColor: kblack,
            activeColor: kblack,
            thumbColor: primaryColor,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
