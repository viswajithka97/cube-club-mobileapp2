// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:Dopamine.fit/home_page/models/feed_model.dart';
import 'package:better_player_plus/better_player_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../core/constants.dart';

class ChatVideoPlayerPreview extends StatefulWidget {
  const ChatVideoPlayerPreview({
    Key? key,
    required this.videoUrl,
    required this.isPortrait,
    this.autoplay = false,
    this.isFeedPage = false,
    this.model,
  }) : super(key: key);
  final String videoUrl;
  final bool isPortrait;
  final bool autoplay, isFeedPage;
  final FeedDataModel? model;

  @override
  State<ChatVideoPlayerPreview> createState() => _ChatVideoPlayerPreviewState();
}

class _ChatVideoPlayerPreviewState extends State<ChatVideoPlayerPreview> {
  late VideoPlayerController videoPlayerController;
  BetterPlayerController? _betterPlayerController;

  var defaultVideo = "";
  @override
  void initState() {
    super.initState();
    // setState(() {
    //   defaultVideo = widget.videoUrl;
    // });

    if (widget.videoUrl.isNotEmpty) {
      BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
        BetterPlayerDataSourceType.network,
        widget.videoUrl,
      );
      _betterPlayerController = BetterPlayerController(
        BetterPlayerConfiguration(
            aspectRatio: 9 / 16,
            autoDetectFullscreenAspectRatio: true,
            expandToFill: true,
            fit: BoxFit.cover,
            controlsConfiguration: BetterPlayerControlsConfiguration(
                // backgroundColor: transparent,
                // controlBarColor: transparent,
                // iconsColor: transparent,
                showControls: false)),
        betterPlayerDataSource: betterPlayerDataSource,
      );
      setState(() {});
    }
  }

  @override
  void dispose() {
    _betterPlayerController!.dispose();
    super.dispose();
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
              controller: _betterPlayerController!,
            ),
            Align(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
                  log("sfasd");
                  Get.to(
                    () => VideoFullScreen(
                      path: widget.videoUrl,
                      model: widget.model,
                      isFeedPage: widget.isFeedPage,
                    ),
                    transition: Transition.zoom,
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle, color: kwhite.withOpacity(0.3)),
                  child: Icon(
                    Icons.play_arrow,
                    color: kwhite,
                    size: 40,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VideoFullScreen extends StatefulWidget {
  final String path;
  final bool isFeedPage;
  final FeedDataModel? model;
  const VideoFullScreen({
    super.key,
    required this.path,
    this.isFeedPage = false,
    this.model,
  });

  @override
  State<VideoFullScreen> createState() => _VideoFullScreenState();
}

class _VideoFullScreenState extends State<VideoFullScreen> {
  late VideoPlayerController videoPlayerController;
  BetterPlayerController? _betterPlayerController;

  var defaultVideo = "";
  @override
  void initState() {
    super.initState();

    if (widget.path.isNotEmpty) {
      BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
        BetterPlayerDataSourceType.network,
        widget.path,
      );
      _betterPlayerController = BetterPlayerController(
        BetterPlayerConfiguration(
          aspectRatio: 9 / 16,
          autoDetectFullscreenAspectRatio: true,
          expandToFill: true,
          // fit: BoxFit.cover,
          fullScreenByDefault: false,
          autoPlay: true,
          autoDispose: false,
          controlsConfiguration: BetterPlayerControlsConfiguration(
            enableOverflowMenu: false,
            enableSkips: false,
            enableRetry: false,
            enableFullscreen: false,
            enablePlaybackSpeed: false,
            enableProgressBar: false,
            enableProgressText: false,
            enablePlayPause: false,
            progressBarBackgroundColor: transparent,
            enableMute: false,
            controlBarColor: transparent,
          ),
        ),
        betterPlayerDataSource: betterPlayerDataSource,
      );
      setState(() {});
    }
  }

  @override
  void dispose() {
    _betterPlayerController!.dispose();
    super.dispose();
  }

  bool is_muted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kblack,
      appBar: AppBar(
        backgroundColor: transparent,
        leading: GestureDetector(
          onTap: () {
            Get.back();
            _betterPlayerController!.pause();
            _betterPlayerController!.dispose();
          },
          child: Container(
            margin: EdgeInsets.only(left: 10),
            padding: EdgeInsets.only(right: 1),
            decoration: BoxDecoration(
                color: kwhite.withOpacity(0.1), shape: BoxShape.circle),
            child: Center(
                child: Icon(
              Icons.arrow_back_ios_new,
              color: kwhite,
              size: 20,
            )),
          ),
        ),
      ),
      body: SafeArea(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              BetterPlayer(
                controller: _betterPlayerController!,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        kblack.withOpacity(0.9),
                        transparent,
                        transparent,
                        transparent,
                        kblack.withOpacity(0.8),
                      ]),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: GestureDetector(
                  onTap: () {
                    log("message");
                    setState(() {
                      if (is_muted == false) {
                        _betterPlayerController!.setVolume(0.0);
                      } else {
                        _betterPlayerController!.setVolume(0.8);
                      }
                      is_muted = !is_muted;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(top: 20, left: 20),
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: kwhite.withOpacity(0.2),
                    ),
                    child: Icon(
                      is_muted == false
                          ? Icons.volume_up_rounded
                          : Icons.volume_off_rounded,
                      color: kwhite,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
