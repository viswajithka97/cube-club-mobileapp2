class BotChatHistoryApiModel {
  int messageId;
  int u2BChatId;
  String type;
  String text;
  int userId;

  BotChatHistoryApiModel({
    this.messageId = 0,
    this.u2BChatId = 0,
    this.type = "",
    this.text = "",
    this.userId = 0,
  });

  factory BotChatHistoryApiModel.fromJson(Map<String, dynamic> json) =>
      BotChatHistoryApiModel(
        messageId: json["message_id"] ?? 0,
        u2BChatId: json["u2b_chat_id"] ?? 0,
        type: json["type"] ?? "",
        text: json["text"] ?? "",
        userId: json["user_id"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "message_id": messageId,
        "u2b_chat_id": u2BChatId,
        "type": type,
        "text": text,
        "user_id": userId,
      };
}
