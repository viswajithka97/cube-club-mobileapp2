class BotChatMessageModel {
  String message;
  String messageType;
  DateTime messageTime;
  String contentType;
  int userId;
  BotChatMessageModel({
    required this.message,
    required this.messageType,
    required this.contentType,
    required this.userId,
    messageTime,
  }) : messageTime = messageTime ?? DateTime.now();
}
