import 'dart:developer';

import 'package:cubeclubapp/controllers/user_controller.dart';
import 'package:cubeclubapp/utils/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/common_widgets.dart';
import '../controller/login_controller.dart';

class OtpVerificationPage extends StatefulWidget {
  const OtpVerificationPage({super.key});

  @override
  _OtpVerificationPageState createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  bool isDisabled = true;
  final loginController = Get.find<LoginController>();
  final userController = Get.find<UserController>();

  final _otpTextController = TextEditingController();
  // String phoneNumber = '';
  String emailAdd = '';
  bool isLoading = false;
  // Timer? countdownTimer;
  Duration? myDuration;
  bool isOtpLoading = true;
  final storage = GetStorage();

  @override
  void initState() {
    super.initState();
    var eventLogPayload = {
      "api_name": "createEventlog",
      "module": "otp_verification",
      "sub_module": "verify_otp_page",
      "type": "viewed",
      "temp_id": storage.read('tempid'),
      "key": "JWT",
      "secret": "DOPAMINE"
    };
    userController.createEventlog(eventLogPayload, false);

    // if (Get.arguments['email'].toString().isNotEmpty) {
    //   emailAdd = Get.arguments['email'].toString();
    // }

    // if (Get.arguments['phoneNumber'].toString().isNotEmpty) {
    //   phoneNumber = Get.arguments['phoneNumber'].toString();
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kwhite,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset("assets/icons/logo_icon.svg"),
          kheight10,
          Text(
            loginController.isEmailLogin == false
                ? 'Verify your number'
                : 'Verify your email',
            style: const TextStyle(
              color: Color(0xFF0A0A0A),
              fontSize: 28,
              fontStyle: FontStyle.italic,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              letterSpacing: -1.12,
            ),
          ),
          kheight10,
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              // text: 'Please enter the OTP sent to\nyour whatsapp ',
              text: 'Please enter OTP sent to \n',

              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontSize: 16,
                    height: 1.5,
                    color: primaryBGCharcoal,
                  ),
              children: [
                WidgetSpan(
                  child: SvgPicture.asset(
                    loginController.isEmailLogin == false
                        ? 'assets/icons/whatsapp.svg'
                        : 'assets/icons/email_icon.svg',
                    height: 25,
                  ),
                ),
                TextSpan(
                  text: loginController.isEmailLogin == false
                      ? ' +91 ${loginController.phoneNumber}'
                      : "  ${loginController.email}",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontSize: 16,
                        height: 1.5,
                        color: primaryBGCharcoal,
                      ),
                ),
                TextSpan(
                  text: loginController.isEmailLogin == false
                      ? ' on WhatsApp'
                      : ' on Email',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontSize: 16,
                        height: 1.5,
                        color: primaryBGCharcoal,
                      ),
                ),
              ],
            ),
          ),
          kheight40,
          Container(
            padding: const EdgeInsets.only(bottom: 1),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(padding16 / 2),
                gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    kwhite.withOpacity(0.4),
                    const Color(0xff0B0B0B).withOpacity(0.3),
                    kwhite.withOpacity(0.4),
                  ],
                )),
            child: CupertinoTextField(
              maxLengthEnforcement: MaxLengthEnforcement.enforced,
              controller: _otpTextController,
              placeholder: 'Enter OTP',
              keyboardType: TextInputType.number,
              padding: const EdgeInsets.all(padding16),
              autofocus: false,
              prefixMode: OverlayVisibilityMode.always,
              textAlign: TextAlign.center,
              maxLength: 10,
              clearButtonMode: OverlayVisibilityMode.editing,
              placeholderStyle: const TextStyle(
                color: Color(0x330B0B0B),
                fontSize: 16,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                letterSpacing: -0.64,
              ),
              cursorColor: kblack,
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  // fontSize: 14,
                  // letterSpacing: 1.1,
                  // color: primaryBGCharcoal,
                  color: Color(0xFF0A0A0A),
                  fontSize: 16,
                  fontFamily: 'Outfit',
                  fontWeight: FontWeight.w600,
                  letterSpacing: 30,
                ),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(padding16 / 2),
                color: kwhite,
              ),
              onChanged: (e) async {
                if (mounted) {
                  if (e.length >= 6) {
                    isDisabled = false;

                    FocusScope.of(context).unfocus();

                    setState(() {
                      isOtpLoading = false;
                    });

                    userController.otp.value = _otpTextController.text;
                    var payload = {
                      "otp": userController.otp.value.toString(),
                      "mobile": loginController.phoneNumber,
                      "api_name": "verifyOtp",
                      "login_type": "mobile",
                    };
                    var payload1 = {
                      "otp": userController.otp.value,
                      "email": loginController.email.toString(),
                      "api_name": "verifyOtp",
                      "login_type": "email",
                    };
                    if (loginController.isEmailLogin == false) {
                      await userController.verifyOTP(payload).then((value) {
                        setState(() {
                          isOtpLoading = true;
                        });
                        log("payload$payload");
                        var eventLogPayload = {
                          "api_name": "createEventlog",
                          "module": "otp_verification",
                          "sub_module": "otp_verified",
                          "type": "completed",
                          "temp_id": storage.read('tempid'),
                          "key": "JWT",
                          "secret": "DOPAMINE"
                        };
                        log("createAddressAPI verify otp ${eventLogPayload.toString()}");
                        userController.createEventlog(eventLogPayload, false);
                      });
                    } else {
                      log("payload1$payload1");
                      await userController.verifyOTP(payload1).then((value) {
                        setState(() {
                          isOtpLoading = true;
                        });
                        var eventLogPayload = {
                          "api_name": "createEventlog",
                          "module": "otp_verification",
                          "sub_module": "otp_verified",
                          "type": "completed",
                          "temp_id": storage.read('tempid'),
                          "key": "JWT",
                          "secret": "DOPAMINE"
                        };
                        log("createAddressAPI verify otp ${eventLogPayload.toString()}");
                        userController.createEventlog(eventLogPayload, false);
                      });
                    }
                  } else {
                    setState(() {
                      isDisabled = true;
                    });
                  }
                }
                // if (phoneNumber.length == 10) {
                //   FocusScope.of(context).unfocus();
                //   var eventLogPayload = {
                //     "api_name": "createEventlog",
                //     "module": "otp",
                //     "sub_module": "number_enter",
                //     "type": "initiated",
                //     "key": "JWT",
                //     "secret": "DOPAMINE"
                //   };
                //   log("createAddressAPI ${eventLogPayload.toString()}");
                //   userController.createEventlog(
                //       eventLogPayload, false);
                // }
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(28.0),
        child: PrimaryButtonIntroScreen(
          onTap: () async {
            if (_otpTextController.text.length >= 6) {
              isDisabled = false;

              setState(() {
                isOtpLoading = false;
              });

              userController.otp.value = _otpTextController.text;
              var payload = {
                "otp": userController.otp.value.toString(),
                "mobile": loginController.phoneNumber,
                "api_name": "verifyOtp",
                "login_type": "mobile",
              };
              var payload1 = {
                "otp": userController.otp.value,
                "email": loginController.email.toString(),
                "api_name": "verifyOtp",
                "login_type": "email",
              };
              if (loginController.isEmailLogin == false) {
                await userController.verifyOTP(payload).then((value) {
                  setState(() {
                    isOtpLoading = true;
                  });
                  log("payload$payload");
                  var eventLogPayload = {
                    "api_name": "createEventlog",
                    "module": "otp_verification",
                    "sub_module": "otp_verified",
                    "type": "completed",
                    "temp_id": storage.read('tempid'),
                    "key": "JWT",
                    "secret": "DOPAMINE"
                  };
                  log("createAddressAPI verify otp ${eventLogPayload.toString()}");
                  userController.createEventlog(eventLogPayload, false);
                });
              } else {
                log("payload1$payload1");
                await userController.verifyOTP(payload1).then((value) {
                  setState(() {
                    isOtpLoading = true;
                  });
                  var eventLogPayload = {
                    "api_name": "createEventlog",
                    "module": "otp_verification",
                    "sub_module": "otp_verified",
                    "type": "completed",
                    "temp_id": storage.read('tempid'),
                    "key": "JWT",
                    "secret": "DOPAMINE"
                  };
                  log("createAddressAPI verify otp ${eventLogPayload.toString()}");
                  userController.createEventlog(eventLogPayload, false);
                });
              }
            } else {
              setState(() {
                isDisabled = true;
              });
            }
          },
          child: Center(
            child: Text(
              "Verify",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
