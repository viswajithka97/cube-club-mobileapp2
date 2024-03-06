import 'dart:developer';
import 'dart:io';

import 'package:cubeclubapp/controllers/user_controller.dart';
import 'package:cubeclubapp/onboarding/controller/login_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/constants.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userController = Get.put(UserController());
  final loginController = Get.put(LoginController());

  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String deepLink = '';
  String appVersion = '1.0.0';

  String emailAddress = '';
  String userName = '';
  bool isLoading = false;
  // bool _firstClick = true;

  @override
  void initState() {
    super.initState();

    var eventLogPayload = {
      "api_name": "createEventlog",
      "module": "otp",
      "sub_module": "send_otp",
      "type": "viewed",
      "key": "JWT",
      "secret": "DOPAMINE"
    };
    userController.createEventlog(eventLogPayload, false);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        backgroundColor: kwhite,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  kheight40,
                  SvgPicture.asset("assets/icons/logo_icon.svg"),
                  kheight10,
                  const Text(
                    'Login Details',
                    style: TextStyle(
                      color: Color(0xFF0A0A0A),
                      fontSize: 28,
                      fontStyle: FontStyle.italic,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1.12,
                    ),
                  ),
                  kheight10,
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      'Enter your name and whatsapp number to login',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0x7F0A0A0A),
                        fontSize: 12,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.24,
                      ),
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
                      controller: _nameController,
                      placeholder: "Enter you Name",
                      keyboardType: TextInputType.name,
                      padding: const EdgeInsets.all(padding16),
                      autofocus: false,
                      prefixMode: OverlayVisibilityMode.always,
                      textAlign: TextAlign.center,
                      maxLength: 15,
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
                          fontSize: 14,
                          letterSpacing: 1.1,
                          color: primaryBGCharcoal,
                        ),
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(padding16 / 2),
                        color: kwhite,
                      ),
                      onChanged: (e) {
                        if (mounted) {
                          setState(() {
                            // phoneNumber = e.toString();
                          });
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
                  kheight40,
                  loginController.isEmailLogin.value
                      ? Container(
                          padding: const EdgeInsets.only(bottom: 1),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(padding16 / 2),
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
                            controller: _emailController,
                            placeholder: "Enter you email",
                            keyboardType: TextInputType.emailAddress,
                            padding: const EdgeInsets.all(padding16),
                            autofocus: false,
                            prefixMode: OverlayVisibilityMode.always,
                            textAlign: TextAlign.center,
                            maxLength: 30,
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
                                fontSize: 14,
                                letterSpacing: 1.1,
                                color: primaryBGCharcoal,
                              ),
                            ),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(padding16 / 2),
                              color: kwhite,
                            ),
                            onChanged: (e) {
                              if (mounted) {
                                setState(() {
                                  // phoneNumber = e.toString();
                                });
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
                        )
                      : Container(
                          padding: const EdgeInsets.only(bottom: 1),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(padding16 / 2),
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
                            controller: loginController.isEmailLogin.value
                                ? _emailController
                                : _phoneNumberController,
                            placeholder:
                                // "Enter you email"
                                //     :
                                'Enter your WhatsApp number',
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
                                fontSize: 14,
                                letterSpacing: 1.1,
                                color: primaryBGCharcoal,
                              ),
                            ),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(padding16 / 2),
                              color: kwhite,
                            ),
                            onChanged: (e) {
                              if (mounted) {
                                setState(() {
                                  // phoneNumber = e.toString();
                                });
                              }
                              if (e.length == 10) {
                                FocusScope.of(context).unfocus();
                                var eventLogPayload = {
                                  "api_name": "createEventlog",
                                  "module": "otp",
                                  "sub_module": "number_enter",
                                  "type": "initiated",
                                  "key": "JWT",
                                  "secret": "DOPAMINE"
                                };
                                log("createAddressAPI ${eventLogPayload.toString()}");
                                userController.createEventlog(
                                    eventLogPayload, false);
                              }
                            },
                          ),
                        ),
                  kheight50,
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "or login with",
                        style: TextStyle(
                          color: kblack,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  kheight30,
                  GetBuilder<LoginController>(builder: (controller) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            // _emailController.clear();
                            // phoneNumber = '';
                            // _phoneNumberController!.clear();
                            loginController.isEmailLogin.value =
                                !loginController.isEmailLogin.value;

                            loginController.update();
                          },
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: kwhite,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFE4E4E4),
                              ),
                            ),
                            child: loginController.isEmailLogin.value == true
                                ? SvgPicture.asset(
                                    "images/intro_whatsapp_icon.svg",
                                  )
                                : SvgPicture.asset(
                                    "images/email_icon.svg",
                                  ),
                          ),
                        ),
                        kwidth15,
                        GestureDetector(
                          onTap: () {
                            // loginController.signInWithGoogle();
                          },
                          child: Align(
                            alignment: Alignment.center,
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: kwhite,
                                border: Border.all(
                                  color: const Color(0xFFE4E4E4),
                                ),
                              ),
                              child: SvgPicture.asset(
                                "images/google-icon.svg",
                              ),
                            ),
                          ),
                        ),
                        kwidth15,
                        Platform.isIOS
                            ? GestureDetector(
                                onTap: () {
                                  // loginController.signInWithApple();
                                },
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: kwhite,
                                      border: Border.all(
                                        color: const Color(0xFFE4E4E4),
                                      ),
                                    ),
                                    child: Image.asset(
                                      "images/apple-icon.png",
                                      color: kblack,
                                      height: 32,
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox(),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
        //       bottomNavigationBar: Padding(
        //           padding: const EdgeInsets.all(28.0),
        //           child: PrimaryButtonIntroScreen(
        //             onTap: () {
        //               print(
        //                   "loginController.isEmailLogin ${loginController.isEmailLogin.value}");
        //               loginController.phoneNumber = _phoneNumberController.text;
        //               loginController.userName = _nameController.text;
        //               if (loginController.isEmailLogin.value == false) {
        //                 if (_nameController.text.isNotEmpty &&
        //                     loginController.phoneNumber.length == 10 &&
        //                     loginController.phoneNumber.isNotEmpty) {
        //                   setState(() {
        //                     isLoading = true;
        //                   });
        //                   var payload1 = {
        //                     "mobile": loginController.phoneNumber,
        //                     "name": _nameController.text.toString(),
        //                     "login_type": "mobile",
        //                   };

        //                   UserServices.sendOTP(payload1).then((value) async {
        //                     if (value["msg"] == "Account under deletion") {
        //                       print("Account deleted${value["data"]["user_id"]}");

        //                       Get.to(
        //                           () => AccountDeletetionFinal(
        //                               userId: value["data"]["user_id"]),
        //                           transition: Transition.cupertino);
        //                     } else {
        //                       if (value['success'] == true) {
        //                         storage.write("tempid", value['data']['temp_id']);
        //                         log("temp_id${value['data']['temp_id']}");

        //                         // Get.to(
        //                         //   () => const OtpVerificationPage(),
        //                         //   transition: Transition.downToUp,
        //                         //   arguments: {
        //                         //     'phoneNumber': phoneNumber.toString(),
        //                         //   },
        //                         // )!
        //                         //     .then((value) {

        //                         // });
        //                         setState(() {
        //                           isLoading = false;
        //                         });
        //                         var eventLogPayload = {
        //                           "api_name": "createEventlog",
        //                           "module": "otp",
        //                           "sub_module": "otp_sent_success",
        //                           "type": "completed",
        //                           "temp_id": storage.read('tempid'),
        //                           "key": "JWT",
        //                           "secret": "DOPAMINE"
        //                         };
        //                         log(eventLogPayload.toString());
        //                         userController.createEventlog(
        //                             eventLogPayload, false);
        //                         Future.delayed(const Duration(seconds: 1), () {
        //                           // controller.pageController!.animateToPage(
        //                           controller.pageController!.nextPage(
        //                               duration: const Duration(milliseconds: 300),
        //                               curve: Curves.easeIn);
        //                           // duration: Duration(milliseconds: 300),
        //                           // curve: Curves.easeIn,
        //                           // );
        //                         });
        //                       } else {
        //                         setState(() {
        //                           isLoading = false;
        //                         });
        //                         showDialog(
        //                           context: context,
        //                           builder: (BuildContext context) {
        //                             return WarningDialog(
        //                               description:
        //                                   //  _nameController.text.isEmpty
        //                                   //     ? 'Invalid Name'
        //                                   //     :
        //                                   'Invalid Mobile Number',
        //                               btnTitle: 'Ok',
        //                               onTap: () {
        //                                 Navigator.of(context).pop();
        //                               },
        //                             );
        //                           },
        //                         );
        //                       }
        //                     }
        //                   });
        //                 } else {
        //                   setState(() {
        //                     isLoading = false;
        //                   });
        //                   showDialog(
        //                     context: context,
        //                     builder: (BuildContext context) {
        //                       return WarningDialog(
        //                         description:
        //                             //  _nameController.text.isEmpty
        //                             //     ? 'Invalid Name'
        //                             //     :
        //                             'please enter your name and email',
        //                         btnTitle: 'Ok',
        //                         onTap: () {
        //                           Navigator.of(context).pop();
        //                         },
        //                       );
        //                     },
        //                   );
        //                 }
        //               } else {
        //                 if (isLoading == false) {
        //                   if (_nameController.text.isNotEmpty &&
        //                       _emailController.text.isNotEmpty) {
        //                     loginController.email = _emailController.text;
        //                     setState(() {
        //                       isLoading = true;
        //                     });
        //                     var payload1 = {
        //                       "email": loginController.email,
        //                       "name": _nameController.text.toString(),
        //                       "login_type": "email",
        //                     };

        //                     UserServices.sendOTP(payload1).then((value) {
        //                       if (value['success'] == true) {
        //                         storage.write("tempid", value['data']['temp_id']);
        //                         log("temp_id${value['data']['temp_id']}");

        //                         // Get.to(
        //                         //   () => const OtpVerificationPage(),
        //                         //   transition: Transition.downToUp,
        //                         //   arguments: {
        //                         //     'phoneNumber': phoneNumber.toString(),
        //                         //   },
        //                         // )!
        //                         //     .then((value) {

        //                         // });
        //                         setState(() {
        //                           isLoading = false;
        //                         });
        //                         var eventLogPayload = {
        //                           "api_name": "createEventlog",
        //                           "module": "otp",
        //                           "sub_module": "otp_sent_success",
        //                           "type": "completed",
        //                           "temp_id": storage.read('tempid'),
        //                           "key": "JWT",
        //                           "secret": "DOPAMINE"
        //                         };
        //                         log(eventLogPayload.toString());
        //                         userController.createEventlog(
        //                             eventLogPayload, false);
        //                         Future.delayed(const Duration(seconds: 1), () {
        //                           // controller.pageController!.animateToPage(
        //                           controller.pageController!.nextPage(
        //                               duration: const Duration(milliseconds: 300),
        //                               curve: Curves.easeIn);
        //                           // duration: Duration(milliseconds: 300),
        //                           // curve: Curves.easeIn,
        //                           // );
        //                         });
        //                       } else {
        //                         setState(() {
        //                           isLoading = false;
        //                         });
        //                         showDialog(
        //                           context: context,
        //                           builder: (BuildContext context) {
        //                             return WarningDialog(
        //                               description:
        //                                   //  _nameController.text.isEmpty
        //                                   //     ? 'Invalid Name'
        //                                   //     :
        //                                   'Invalid Mobile Number',
        //                               btnTitle: 'Ok',
        //                               onTap: () {
        //                                 Navigator.of(context).pop();
        //                               },
        //                             );
        //                           },
        //                         );
        //                       }
        //                     });
        //                   } else {
        //                     setState(() {
        //                       isLoading = false;
        //                     });
        //                     showDialog(
        //                       context: context,
        //                       builder: (BuildContext context) {
        //                         return WarningDialog(
        //                           description:
        //                               //  _nameController.text.isEmpty
        //                               //     ? 'Invalid Name'
        //                               //     :
        //                               'Invalid Email',
        //                           btnTitle: 'Ok',
        //                           onTap: () {
        //                             Navigator.of(context).pop();
        //                           },
        //                         );
        //                       },
        //                     );
        //                   }
        //                 }
        //               }
        //             },
        //             child: Center(
        //               child: isLoading
        //                   ? const SizedBox(
        //                       height: 40,
        //                       child: LoadingIndicator(
        //                         indicatorType: Indicator.ballPulse,
        //                         colors: [kwhite],
        //                         strokeWidth: 2,
        //                       ),
        //                     )
        //                   : Text(
        //                       "Get OTP",
        //                       textAlign: TextAlign.center,
        //                       style: Theme.of(context)
        //                           .textTheme
        //                           .displayMedium!
        //                           .copyWith(
        //                             color: primaryButtonYellow,
        //                             fontWeight: FontWeight.bold,
        //                           ),
        //                     ),
        //             ),
        // ))
      );
    });
  }
}
