// ignore_for_file: unused_local_variable

import 'dart:developer';
import 'dart:io';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:socket_io_client/socket_io_client.dart';

import '../../core/constants.dart';
import '../controller/chat_bot_controller.dart';
import '../controller/chat_bot_message_model.dart';

class CubeBotPage extends StatefulWidget {
  const CubeBotPage({super.key});

  @override
  State<CubeBotPage> createState() => _CubeBotPageState();
}

class _CubeBotPageState extends State<CubeBotPage> {
  final chatBotControler = Get.isRegistered<ChatBotController>()
      ? Get.find<ChatBotController>()
      : Get.put(ChatBotController());

  String message = '';
  String pageTitle = '';
  File? selectedFile;
  int selectedServiceid = 0;
  late IO.Socket socket;
  UserController userController = Get.find();

  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() async {
    super.dispose();
    socket.dispose();
  }

  @override
  void initState() {
    super.initState();
    chatBotControler.createChatRoom().then((value) {
      if (value != null) {
        chatBotControler.getU2bChatHistory();
        initSocket();
      }
    });
  }

  void initSocket() async {
    chatBotControler.isTypingEnabled.value = false;
    log("called");
    socket = io(
        "$BASE_URL/u2bRoom",
        OptionBuilder()
            .setTransports(['websocket'])
            .disableAutoConnect()
            .build());
    socket.connect();
    socket.onConnect(
      (mainData) {
        socket.emit(
          'u2bRoom',
          {
            // 'username': userController.user.value.firstName.toString(),
            'room_id': chatBotControler.botChatId,
            "user_id": userController.user.value.userId,
          },
        );
        socket.on(
          'message',
          (data) {
            log("message recieved");
            chatBotControler.isTypingEnabled.value = false;
            chatBotControler.update(["switch-value"]);

            chatBotControler.chatMessages.insert(
              0,
              BotChatMessageModel(
                message: data["message"].toString(),
                messageType: data['user_id'].toString() ==
                        userController.user.value.userId.toString()
                    ? 'sender'
                    : 'receiver',
                userId: int.parse(data['user_id'].toString()),
                // senderName:
                //     data['username'].toString().capitalizeFirst.toString(),
                messageTime: DateTime.parse(data['created_at'].toString()),
                contentType: data['message_type'].toString(),
              ),
            );
            chatBotControler.update(["switch-value"]);
          },
        );
        socket.on("typing", (data) {
          log("typing");
          chatBotControler.isTypingEnabled.value = true;
          chatBotControler.update(["switch-value"]);
        });
      },
    );
  }

  void sendMessages({required String type}) {
    if (_controller.text.trim().isNotEmpty) {
      final text = _controller.text.toString();

      socket.emit(
        'chat',
        {
          "user_id": userController.user.value.userId,
          "room_id": chatBotControler.botChatId,
          "message": text.toString(),
          "message_type": type,
        },
      );
      log("message sent");
      _controller.clear();
      FocusScope.of(context).unfocus();
    }
  }

  // void _showSuggestions(BuildContext context, ChatBotController controller) {
  //   showGeneralDialog(
  //     barrierLabel: "",
  //     barrierDismissible: true,
  //     barrierColor: Colors.transparent.withOpacity(0.2),
  //     transitionDuration: Duration(milliseconds: 300),
  //     context: context,
  //     pageBuilder: (context, anim1, anim2) {
  //       return Align(
  //         alignment: Alignment.bottomCenter,
  //         child: Container(
  //           // width: Get.wi,
  //           child: ListView.separated(
  //             padding: EdgeInsets.only(top: 10, bottom: 10),
  //             shrinkWrap: true,
  //             physics: NeverScrollableScrollPhysics(),
  //             itemBuilder: (context, index) {
  //               return GestureDetector(
  //                 onTap: () {
  //                   Get.back();
  //                   socket.emit(
  //                     'chat',
  //                     {
  //                       "user_id": controller.userController.user.value.userId,
  //                       "room_id": controller.botChatId,
  //                       "message": userController.userType == "expert"
  //                           ? botSuggestListForExpert[index].toString()
  //                           : botSuggestListForCustomer[index].toString(),
  //                       "message_type": "text",
  //                     },
  //                   );
  //                 },
  //                 child: Container(
  //                   // width: Get.width,
  //                   padding: EdgeInsets.all(14),
  //                   child: Material(
  //                     color: Colors.transparent,
  //                     child: Row(
  //                       children: [
  //                         Padding(
  //                           padding: const EdgeInsets.only(left: 16.0),
  //                           child: Text(
  //                             "${index + 1}.",
  //                             style: style16Blackw400,
  //                           ),
  //                         ),
  //                         Container(
  //                           margin: EdgeInsets.only(left: 16),
  //                           child: Container(
  //                             padding: EdgeInsets.only(left: 10),
  //                             width: Get.width / 1.5,
  //                             child: Text(
  //                               userController.userType == "expert"
  //                                   ? botSuggestListForExpert[index].toString()
  //                                   : botSuggestListForCustomer[index]
  //                                       .toString(),
  //                               style: style16Blackw400,
  //                             ),
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //               );
  //             },
  //             separatorBuilder: (context, index) => Container(
  //               height: 1,
  //               color: primaryBGGreyLight,
  //             ),
  //             itemCount: userController.userType == "expert"
  //                 ? botSuggestListForExpert.length
  //                 : botSuggestListForCustomer.length,
  //           ),
  //           margin: EdgeInsets.only(bottom: 100, left: 16, right: 16),
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: kradius8,
  //           ),
  //         ),
  //       );
  //     },
  //     transitionBuilder: (context, anim1, anim2, child) {
  //       return SlideTransition(
  //         position:
  //             Tween(begin: Offset(0, 1), end: Offset(0, 0)).animate(anim1),
  //         child: child,
  //       );
  //     },
  //   );
  // }

  _displayViewWithType(int index, String type) {
    log("type " + type);
    final REGEXEMOJI = RegExp(
        r'(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])');
    var path = '';
    path = chatBotControler.chatMessages[index].message.split('/').last;
    switch (type) {
      case 'image':
        return InkWell(
          onTap: () {
            // Get.to(
            //   ImageViewWidget(
            //     imageUrl: chatMessages[index].message,
            //   ),
            //   fullscreenDialog: true,
            //   curve: Curves.easeInToLinear,
            //   popGesture: true,
            //   preventDuplicates: true,
            //   transition: Transition.native,
            // );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(
              imageUrl: chatBotControler.chatMessages[index].message,
              fit: BoxFit.fitHeight,
              height: 250,
              width: MediaQuery.of(context).size.width * 0.4,
              errorWidget: (context, url, error) => const Icon(
                Icons.error,
              ),
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator.adaptive(),
              ),
            ),
          ),
        );
      case 'text':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              constraints: BoxConstraints(
                // minWidth: 20,
                maxWidth: Get.width / 1.5,
              ),
              child: Text(
                chatBotControler.chatMessages[index].message,
                style: TextStyle(
                  color: chatBotControler.chatMessages[index].messageType ==
                          "sender"
                      ? kwhite
                      : kblack,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            )
          ],
        );

      default:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              constraints: BoxConstraints(
                // minWidth: 20,
                maxWidth: Get.width / 1.5,
              ),
              child: Text(
                chatBotControler.chatMessages[index].message,
                style: TextStyle(
                  color: chatBotControler.chatMessages[index].messageType ==
                          "sender"
                      ? kwhite
                      : kblack,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            )
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: scaffoldColor1,
        appBar: AppBar(
          backgroundColor: kwhite,
          leading: IconButton(
              onPressed: () {
                Get.back();
                socket.disconnect();
                socket.dispose();
              },
              icon: Icon(
                Icons.chevron_left_outlined,
                color: kblack,
              )),
          // shape: appbarShape,
          systemOverlayStyle: appbarDarkOverlay,
          title: Row(
            children: [
              CircleAvatar(
                backgroundColor: kblack,
                backgroundImage: AssetImage(AssetImages.cubeBotIcon),
              ),
              kwidth10,
              Text(
                "Cube Coach",
                style: TextStyle(
                  color: kblack,
                  fontStyle: FontStyle.italic,
                ),
              )
            ],
          ),
        ),
        body: GetBuilder<ChatBotController>(
          id: "switch-value",
          builder: (context) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ListView.builder(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    reverse: true,
                    // controller: _scrollController,
                    itemCount: chatBotControler.chatMessages.length,
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(top: 10, bottom: 10),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        child: Align(
                          alignment: (chatBotControler
                                      .chatMessages[index].messageType ==
                                  "receiver"
                              ? Alignment.topLeft
                              : Alignment.topRight),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(chatBotControler
                                            .chatMessages[index].messageType ==
                                        "receiver"
                                    ? 0
                                    : 20),
                                bottomRight: Radius.circular(chatBotControler
                                            .chatMessages[index].messageType ==
                                        "receiver"
                                    ? 20
                                    : 0),
                                topRight: Radius.circular(20),
                                topLeft: Radius.circular(20),
                              ),
                              color: (chatBotControler
                                          .chatMessages[index].messageType ==
                                      "receiver"
                                  ? kwhite
                                  : kblack),
                            ),
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 20,
                            ),
                            child: _displayViewWithType(
                                index,
                                chatBotControler
                                    .chatMessages[index].contentType),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: kwhite,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      )),
                  padding: EdgeInsets.only(
                    top: 16,
                    bottom: 30,
                    left: 16,
                    right: 16,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Bounceable(
                      //   onTap: () {
                      //     Future.delayed(
                      //       Duration(milliseconds: 300),
                      //       () {
                      //         // _showSuggestions(Get.context!, chatBotControler);

                      //         // showDialog(
                      //         //   context: context,
                      //         //   builder:
                      //         //       (BuildContext context) {
                      //         //     return BotSuggestionsPopup(
                      //         //       socket: socket,
                      //         //     );
                      //         //   },
                      //         // );
                      //       },
                      //     );
                      //   },
                      //   child: Chip(
                      //     label: Text(
                      //       "Suggestions",
                      //       style: const TextStyle(color: primaryColor),
                      //     ),
                      //     backgroundColor: kwhite,
                      //     side: const BorderSide(
                      //       color: primaryColor,
                      //       width: 1,
                      //     ),
                      //   ),
                      // ),
                      kheight10,
                      Row(
                        children: [
                          Flexible(
                            child: Container(
                              decoration: BoxDecoration(
                                color: kwhite,
                                border: Border.all(color: borderColor),
                                borderRadius: BorderRadius.circular(56),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 16.0),
                                child: CupertinoTextField.borderless(
                                  padding: const EdgeInsets.all(14),
                                  maxLines: 4,
                                  controller: _controller,
                                  minLines: 1,
                                  placeholder: 'Type message here',
                                  keyboardType: TextInputType.text,
                                  textInputAction: TextInputAction.unspecified,

                                  // onChanged: (value) {},
                                ),
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              sendMessages(type: "text");
                            },
                            icon: SvgPicture.asset(
                              AssetImages.messageForwardIcon,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                )
                // Obx(
                //   () => chatBotControler.isTypingEnabled.value == true
                //       ? Padding(
                //           padding: const EdgeInsets.only(
                //             left: 16.0,
                //             right: 16.0,
                //             bottom: 8,
                //           ),
                //           child: Row(
                //             mainAxisAlignment: MainAxisAlignment.end,
                //             children: [
                //               Text(
                //                 "Dopamine Bot",
                //                 style: TextStyle(
                //                   fontWeight: FontWeight.w600,
                //                   fontSize: 12,
                //                   color: primaryLogoColor,
                //                 ),
                //               ),
                //               SizedBox(
                //                 height: 15,
                //                 width: 20,
                //                 child: RiveAnimation.asset(
                //                   "rive/typing_anim.riv",
                //                 ),
                //               ),
                //             ],
                //           ),
                //         )
                //       : SizedBox(),
                // ),
              ],
            );
          },
        ),
      ),
    );
  }
}
