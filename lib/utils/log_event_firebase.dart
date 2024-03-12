import 'dart:developer';

import 'package:get_storage/get_storage.dart';

import '../main.dart';

logEventFirebase({
  required String eventName,
  // required int userId,
  required String userName,
}) async {
  final storage = GetStorage();
  String userId = storage.read('user_id') ?? "";
  await firebaseanalytics.setUserId(id: userId.toString());

  await firebaseanalytics.logLogin(loginMethod: "mobile");

  await firebaseanalytics.logEvent(
    name: eventName,
    parameters: {
      "user_id": userId,
      "event": eventName,
      "user_name": userName,
    },
  ).then((value) {
    log("event logged");
  });
}
