import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';

import '../../../core/constants.dart';
import '../../model/product_videos_model.dart';

class YoutubePlayerWidget extends StatefulWidget {
  final ProductVideos details;
  const YoutubePlayerWidget({
    Key? key,
    required this.details,
  }) : super(key: key);

  @override
  State<YoutubePlayerWidget> createState() => _PlayVideoFromVimeoIdState();
}

class _PlayVideoFromVimeoIdState extends State<YoutubePlayerWidget> {
  String thumbnail = "";
  late final PodPlayerController controller;
  @override
  void initState() {
    // getVideoThumbnail();
    controller = PodPlayerController(
      // playVideoFrom: PlayVideoFrom.youtube(widget.details.link),
      playVideoFrom: widget.details.link.contains("firebase")
          ? PlayVideoFrom.network(widget.details.link)
          : PlayVideoFrom.youtube(widget.details.link),
      podPlayerConfig: const PodPlayerConfig(
        videoQualityPriority: [720, 360],
        autoPlay: false,
      ),
    )..initialise();
    super.initState();

    log("video link " + widget.details.link);
  }

  _checkId() {
    final url = widget.details.link.split("d/").last;
    final id = url.split("/").first;
    log("video id " + id);
    return "https://www.googleapis.com/drive/v3/files/${id}?alt=media";
  }

  getVideoThumbnail() async {
    final id = widget.details.link.split('/').last;

    setState(() {
      thumbnail = 'https://img.youtube.com/vi/${id}/0.jpg';
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kblack,
      body: SafeArea(
        child: Center(
          child: ListView(
            shrinkWrap: true,
            children: [
              PodVideoPlayer(
                controller: controller,
                videoThumbnail: DecorationImage(
                  image: NetworkImage(
                    thumbnail,
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
