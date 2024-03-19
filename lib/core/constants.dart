// ignore_for_file: constant_identifier_names, non_constant_identifier_names, deprecated_member_use

import 'dart:io';

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../utils/env_config.dart';

// const Color primaryLogoColor = Color(0xffFF4A01);
const Color primaryBGCharcoal = Color(0xff6F7379);
const Color primaryBGBlack = Color(0xff222831);
const Color scaffoldColor1 = Color(0xffF7F5F2);

const Color primaryBGG = Color(0xffE5E5E5);
const Color primaryTextColor = Color(0xff1A1F26);
const Color primaryBGGreyNew = Color(0xffF8F8F8);
const Color misMatchPopupColor = Color(0xffFF3D3D);

const Color borderColor = Color(0xffF7F5F2);
Color primaryTextGrey = const Color(0xff0B0B0B).withOpacity(0.5);

const Color primaryColor = Color(0xFFFFDF00);
const Color primaryBlue = Color(0xff2988F6);
const Color primaryLightCharcoalColor = Color(0xff9AA0A9);

const Color transparent = Colors.transparent;

const Color kblack = Colors.black;
const Color kwhite = Color(0xffFFFFFF);

const Color textColor3 = Color(0xffABB2BC);
const Color secondaryTextColor = Color(0xff6A7079);

const Color chatFieldColor = Color(0xffEFEFEF);

const String poppinsFont = "poppins";

// padding constants

const double padding12 = 12.0;
const double padding14 = 14.0;
const double padding16 = 16.0;
const double padding17 = 17.0;
const double padding19 = 19.0;

const double defaultBorderRadius = 10.0;

String squadTitle = "Community";

int meditaion_category_id = 16;
int early_bird_category_id = 37;
int transform_category_id = 45;

String BASE_URL = EnvConfig.ENV.toLowerCase() == 'local'
    ? localHostUrl
    : EnvConfig.ENV.toLowerCase() == 'dev'
        ? "http://cubeclub-stag-api.eba-umag6muz.ap-south-1.elasticbeanstalk.com"
        : "http://cubeclub-prod-api.eba-umag6muz.ap-south-1.elasticbeanstalk.com";

// overlay style

final String localHostUrl =
    Platform.isAndroid ? "http://10.0.2.2:4444" : "http://127.0.0.1:4444";

SystemUiOverlayStyle appbarDarkOverlay = SystemUiOverlayStyle.dark;
SystemUiOverlayStyle appbarWhiteOverlay = SystemUiOverlayStyle.light;
SystemUiOverlayStyle appbarCustomOverlay = Platform.isIOS
    ? SystemUiOverlayStyle.dark
    : const SystemUiOverlayStyle(
        statusBarColor: transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: kblack,
        systemNavigationBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.dark,
      );
SystemUiOverlayStyle appbarLightOverlay = Platform.isIOS
    ? SystemUiOverlayStyle.light
    : const SystemUiOverlayStyle(
        statusBarColor: transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: kblack,
        systemNavigationBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
      );

SystemUiOverlayStyle appbarOverLay = Platform.isIOS
    ? SystemUiOverlayStyle.light
    : const SystemUiOverlayStyle(
        statusBarColor: transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.dark,
      );

const style14Blackw400 =
    TextStyle(fontSize: 14, color: primaryBGBlack, fontWeight: FontWeight.w400);

// Height Constants
const kheight2 = SizedBox(height: 2);
const kheight3 = SizedBox(height: 3);
const kheight4 = SizedBox(height: 4);
const kheight5 = SizedBox(height: 5);
const kheight7 = SizedBox(height: 7);
const kheight8 = SizedBox(height: 8);
const kheight10 = SizedBox(height: 10);
const kheight12 = SizedBox(height: 12);
const kheight14 = SizedBox(height: 14);
const kheight15 = SizedBox(height: 15);
const kheight16 = SizedBox(height: 16);
const kheight20 = SizedBox(height: 20);
const kheight22 = SizedBox(height: 22);
const kheight25 = SizedBox(height: 25);
const kheight30 = SizedBox(height: 30);
const kheight40 = SizedBox(height: 40);
const kheight50 = SizedBox(height: 50);
const kheight100 = SizedBox(height: 100);

// Width Constants
const kwidth2 = SizedBox(width: 2);
const kwidth3 = SizedBox(width: 3);
const kwidth4 = SizedBox(width: 4);
const kwidth5 = SizedBox(width: 5);
const kwidth6 = SizedBox(width: 6);
const kwidth8 = SizedBox(width: 8);
const kwidth10 = SizedBox(width: 10);
const kwidth12 = SizedBox(width: 12);
const kwidth14 = SizedBox(width: 14);
const kwidth20 = SizedBox(width: 20);
const kwidth30 = SizedBox(width: 30);
const kwidth40 = SizedBox(width: 40);
const kwidth15 = SizedBox(width: 15);
const kwidth16 = SizedBox(width: 16);
const kwidth18 = SizedBox(width: 18);
const kwidth120 = SizedBox(width: 20);

// Border Radius Constants
BorderRadius kradius4 = BorderRadius.circular(4.0);
BorderRadius kradius6 = BorderRadius.circular(6.0);
BorderRadius kradius8 = BorderRadius.circular(8.0);
BorderRadius kradius10 = BorderRadius.circular(10.0);
BorderRadius kradius12 = BorderRadius.circular(12.0);
BorderRadius kradius13 = BorderRadius.circular(13.0);
BorderRadius kradius14 = BorderRadius.circular(14.0);
BorderRadius kradius16 = BorderRadius.circular(16.0);
BorderRadius kradius20 = BorderRadius.circular(20.0);
BorderRadius kradius22 = BorderRadius.circular(22.0);
BorderRadius kradius37 = BorderRadius.circular(37.0);

// Border Radius side wise

Radius singleRadius4 = const Radius.circular(4);
Radius singleRadius6 = const Radius.circular(6);
Radius singleRadius10 = const Radius.circular(10);

// Arrow Back Icon

arrowBackNew({required VoidCallback ontap, Color color = primaryBGBlack}) {
  return GestureDetector(
    onTap: ontap,
    child: Padding(
      padding: const EdgeInsets.all(15.0),
      child: SvgPicture.asset(
        AssetImages.arrow_left,
        color: color,
      ),
    ),
  );
}
