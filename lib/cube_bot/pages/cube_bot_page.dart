// ignore_for_file: unused_local_variable

import 'dart:developer';
import 'dart:io';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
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

  final suggestions = [
    "create a personalised workout plan",
    "create a personalised diet plan",
    "help me create a healthy lifestyle"
  ];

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
                backgroundImage: AssetImage(AssetImages.ai_assistant),
              ),
              kwidth10,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Cube Coach",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      color: kblack,
                      letterSpacing: -0.4,
                      fontFamily: "poppins",
                    ),
                  ),
                  kheight2,
                  Obx(
                    () => chatBotControler.isTypingEnabled.value == true
                        ? Padding(
                            padding: const EdgeInsets.only(
                              right: 16.0,
                              bottom: 8,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Typing",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    color: kblack,
                                  ),
                                ),
                                kwidth2,
                                SizedBox(
                                  height: 15,
                                  width: 20,
                                  child: RiveAnimation.asset(
                                    RiveAssets.typing_rive,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : SizedBox(),
                  ),
                ],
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
                      Bounceable(
                        onTap: () {
                          Future.delayed(
                            Duration(milliseconds: 300),
                            () {},
                          );
                        },
                        child: Container(
                          width: Get.width,
                          height: 50,
                          child: ListView.separated(
                              itemCount: suggestions.length,
                              separatorBuilder: (context, index) => kwidth8,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    socket.emit(
                                      'chat',
                                      {
                                        "user_id": chatBotControler
                                            .userController.user.value.userId,
                                        "room_id": chatBotControler.botChatId,
                                        "message": suggestions[index],
                                        "message_type": "text",
                                      },
                                    );
                                  },
                                  child: Chip(
                                    label: Text(
                                      suggestions[index],
                                      style:
                                          const TextStyle(color: primaryBlue),
                                    ),
                                    backgroundColor: Color(0xffE4F0FF),
                                  ),
                                );
                              }),
                        ),
                      ),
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
