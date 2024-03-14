import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../core/api_end_points/cube_bot_end_points.dart';
import '../../utils/api_services.dart';
import '../model/bot_chat_history.dart';
import '../model/bot_preference_model.dart';
import 'chat_bot_message_model.dart';

class ChatBotController extends GetxController {
  final userController = Get.find<UserController>();
  bool notificationValue = false;
  bool isSettingsClicked = false;
  bool muteValue = false;
  RxBool isTypingEnabled = false.obs;

  int? index;

  var chatHistory = <BotChatHistoryApiModel>[];

  List<BotChatMessageModel> chatMessages = [];
  var botPrferenceModel = BotPrferenceModel().obs;

  String botChatId = "";

  Future createChatRoom() async {
    try {
      var payload = {
        "user_id": userController.user.value.userId,
        "api_name": "createU2BChat",
      };

      final response = await ApiServices()
          .apiPostMethod(apiUrl: CubeBotEndPoints.createChat, params: payload);

      if (response != null) {
        final jsonDec = json.decode(response);

        botChatId = jsonDec["data"][0]["u2b_chat_id"].toString();
        log(botChatId);
        return botChatId;
      }
    } catch (e, stackTrace) {
      log("error in createU2B chat $e\n ", stackTrace: stackTrace);
    }
  }

  selectSuggestion(int selectedIndex) {
    index = selectedIndex;
    update(["suggestion"]);
  }

  getU2bChatHistory() async {
    try {
      var payload = {
        "api_name": "getU2BChatHistory",
        "room_id": botChatId,
      };

      final response = await ApiServices().apiPostMethod(
        apiUrl: CubeBotEndPoints.getChatHistory,
        params: payload,
      );

      if (response != null) {
        final jsonMap = json.decode(response);

        chatHistory = List<BotChatHistoryApiModel>.from(
            jsonMap["data"].map((x) => BotChatHistoryApiModel.fromJson(x)));
        addChatHistoryFromApi();
        // update();
      }
    } catch (e, stackTrace) {
      log("error in getU2BChatHistory $e\n ", stackTrace: stackTrace);
    }
  }

  addChatHistoryFromApi() {
    log(chatHistory.length.toString());
    chatMessages.clear();
    for (var element in chatHistory) {
      chatMessages.add(
        BotChatMessageModel(
          message: element.text.toString(),
          messageType: element.userId.toString() ==
                  userController.user.value.userId.toString()
              ? 'sender'
              : 'receiver',
          // senderName: element.userName.toString().capitalizeFirst.toString(),
          // messageTime: DateTime.parse(element..toString()),
          contentType: element.type.toString(),
          userId: element.userId,
        ),
      );
    }
    update(["switch-value"]);
  }

  Future updateBotPreference({
    required String botDescription,
    required String botName,
    required String personalityTraits,
  }) async {
    try {
      var payload = {
        "api_name": "updateBotPreference",
        "user_id": userController.user.value.userId,
        "asst_name": botName,
        "asst_description": botDescription,
        "pers_traits": personalityTraits,
      };
      final response = await ApiServices().apiPostMethod(
        apiUrl: CubeBotEndPoints.updateBotPreference,
        params: payload,
      );

      if (response != null) {
        // final jsonMap = json.decode(response);
        log(response.toString());
        // isSettingsClicked = false;
        getBotPreference();
        update();

        // update();
      }
    } catch (e, stackTrace) {
      log("error in updateBotPreference $e\n ", stackTrace: stackTrace);
    }
  }

  Future getBotPreference() async {
    final storage = GetStorage();
    try {
      String userId = storage.read('user_id') ?? '';
      var payload = {
        "api_name": "getBotPreference",
        "user_id": int.parse(userId),
      };
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: CubeBotEndPoints.getBotPreference,
        params: payload,
      );

      if (response != null) {
        // final jsonMap = json.decode(response);

        final jsonMap = json.decode(response);
        botPrferenceModel.value = BotPrferenceModel.fromJson(jsonMap['data']);
        update();
        log("getBotPreference" + botPrferenceModel.value.asstName);
      }
    } catch (e, stackTrace) {
      log("error in getBotPreference $e\n ", stackTrace: stackTrace);
    }
  }
}
