class ChannelListModel {
  List<String>? purchaseChannel;

  ChannelListModel({
    this.purchaseChannel,
  });

  factory ChannelListModel.fromJson(Map<String, dynamic> json) =>
      ChannelListModel(
        purchaseChannel: json["purchase_channel"] == null
            ? []
            : List<String>.from(json["purchase_channel"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "purchase_channel": purchaseChannel == null
            ? []
            : List<String>.from(purchaseChannel!.map((x) => x)),
      };
}
