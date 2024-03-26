import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/core/api_end_points/user_end_points.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../controllers/user_controller.dart';
import '../../utils/api_services.dart';

class LoginController extends GetxController {
  final userController = Get.find<UserController>();
  GetStorage storage = GetStorage();

  // initalized firebase auth
  final _auth = FirebaseAuth.instance;

  String phoneNumber = '';
  String userName = '';
  String email = '';

  // initalized google signin
  final _googleSignIn = GoogleSignIn();

  var loginType = "mobile".obs;

  var isEmailLogin = false.obs;

  Future<void> signInWithGoogle() async {
    try {
      log("message");

      final GoogleSignInAccount? googleSignInAccount =
          await _googleSignIn.signIn();
      log("message1");
      if (googleSignInAccount != null) {
        log("message1");

        final GoogleSignInAuthentication googleSignInAuthentication =
            await googleSignInAccount.authentication;
        // getting auth credentials
        log("message2");

        final AuthCredential authCredential = GoogleAuthProvider.credential(
          accessToken: googleSignInAuthentication.accessToken,
          idToken: googleSignInAuthentication.idToken,
        );
        log("message3");

        // passing the credentials for google auth and navigating view
        await _auth.signInWithCredential(authCredential).then((value) async {
          log(value.additionalUserInfo!.profile.toString());
          log(value.additionalUserInfo!.username.toString());
          log(value.additionalUserInfo!.profile!["email"].toString());
          log(value.additionalUserInfo!.profile!["name"].toString());

          final email = value.additionalUserInfo!.profile!["email"].toString();
          final name = value.additionalUserInfo!.profile!["name"].toString();

          var payload1 = {
            "email": email,
            "name": name,
            "login_type": "google",
          };

          await ApiServices()
              .apiPostMethod(
            apiUrl: UserEndPoints.sendOtp,
            params: payload1,
          )
              .then((res) {
            final value = json.decode(res);
            if (value['success'] == true) {
              storage.write("tempid", value['data']['temp_id']);
              log("temp_id${value['data']['temp_id']}");
              var eventLogPayload = {
                "api_name": "createEventlog",
                "module": "google",
                "sub_module": "otp_sent_success",
                "type": "completed",
                "temp_id": storage.read('tempid'),
                "key": "JWT",
                "secret": "CUBECLUB"
              };
              log(eventLogPayload.toString());
              userController.createEventlog(eventLogPayload, false);

              var params = {
                "login_type": "google",
                "email": email,
                "api_name": "verifyOtp",
              };

              userController.verifyOTP(params).then((value) {
                log("google sign in successful");
              });
              // Get.to(
              //   () => const OtpVerificationPage(),
              //   transition: Transition.downToUp,
              //   arguments: {
              //     'phoneNumber': phoneNumber.toString(),
              //   },
              // )!
              //     .then((value) {});
            } else {
              // showDialog(
              //   context: context,
              //   builder: (BuildContext context) {
              //     return WarningDialog(
              //       description:
              //           _nameController.text.isEmpty
              //               ? 'Invalid Name'
              //               : 'Invalid Mobile Number',
              //       btnTitle: 'Ok',
              //       onTap: () {
              //         Navigator.of(context).pop();
              //       },
              //     );
              //   },
              // );
            }
          });
          // Get.offAll(() => ExpertRootPage(
          //       userType: "customer",
          //     ));
        });
      }
    } on FirebaseAuthException catch (e) {
      // error handling
      log("Google Signin Error ${e.message}");
    }
  }

  Future signInWithApple() async {
    try {
      SharedPreferences sharedPref = await SharedPreferences.getInstance();
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      log("message${credential.userIdentifier}");
      log("email${credential.email}");

      String email = credential.email.toString();
      String name = credential.givenName.toString();
      String appleKey = credential.userIdentifier.toString();

      if (credential.email != null) {
        log("adding credentials to storage");
        await sharedPref.setString("appleEmail", email);
        await sharedPref.setString("appleName", name);
      } else {
        log("checking for credentials");
        email = sharedPref.getString("appleEmail") ?? "";
        name = sharedPref.getString("appleName") ?? "";
      }

      log("apple email $email");
      log("apple name $name");

      var payload1 = {
        "email": email,
        "name": name,
        "apple_unique_key": appleKey,
        "login_type": "apple",
      };

      await ApiServices()
          .apiPostMethod(
        apiUrl: UserEndPoints.sendOtp,
        params: payload1,
      )
          .then((res) {
        final value = json.decode(res);
        if (value['success'] == true) {
          storage.write("tempid", value['data']['temp_id']);
          log("temp_id${value['data']['temp_id']}");
          var eventLogPayload = {
            "api_name": "createEventlog",
            "module": "apple",
            "sub_module": "otp_sent_success",
            "type": "completed",
            "temp_id": storage.read('tempid'),
            "key": "JWT",
            "secret": "CUBECLUB"
          };
          log(eventLogPayload.toString());
          userController.createEventlog(eventLogPayload, false);

          var params = {
            "login_type": "apple",
            "email": email,
            "api_name": "verifyOtp",
            "apple_unique_key": appleKey
          };

          userController.verifyOTP(params).then((value) {
            log("apple sign in successful");
          });
          // Get.to(
          //   () => const OtpVerificationPage(),
          //   transition: Transition.downToUp,
          //   arguments: {
          //     'phoneNumber': phoneNumber.toString(),
          //   },
          // )!
        } //     .then((value) {});
      });
    } catch (e) {
      log("Error $e");
    }
  }
}
