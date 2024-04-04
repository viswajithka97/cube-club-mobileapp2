import 'package:better_player_plus/better_player_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../core/constants.dart';
import '../../controller/cube_warranty_controller.dart';

class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;
  const VideoPlayerWidget({required this.videoUrl});

  @override
  State<VideoPlayerWidget> createState() => VideoPlayerWidgetState();
}

class VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController videoPlayerController;

  late BetterPlayerController _betterPlayerController;
  final controller = Get.find<CubeWarrantyController>();

  @override
  void dispose() {
    _betterPlayerController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant VideoPlayerWidget oldWidget) {
    if (widget.videoUrl != oldWidget.videoUrl) {
      initPlayer();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void initState() {
    super.initState();
    initPlayer();
  }

  initPlayer() async {
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      widget.videoUrl,
    );
    _betterPlayerController = BetterPlayerController(
      BetterPlayerConfiguration(
        aspectRatio: 9 / 16,
        autoDetectFullscreenAspectRatio: true,
        expandToFill: true,
        // autoPlay: true,
        fit: BoxFit.cover,
        controlsConfiguration: BetterPlayerControlsConfiguration(
            // backgroundColor: transparent,
            // controlBarColor: transparent,
            // iconsColor: transparent,

            // showControls: false,
            ),
      ),
      betterPlayerDataSource: betterPlayerDataSource,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: kradius10,
      child: Container(
        decoration: BoxDecoration(
          color: kwhite,
        ),
        child: Stack(
          children: [
            BetterPlayer(
              controller: _betterPlayerController,
            ),
          ],
        ),
      ),
    );
  }
}
