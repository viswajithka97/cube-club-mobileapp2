import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:Dopamine.fit/onboarding/pages/login_page.dart';
import 'package:Dopamine.fit/root_page/pages/root_page.dart';
import 'package:Dopamine.fit/utils/button_delay.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';

class IntroVideoPage extends StatefulWidget {
  final bool is_loggedIn;
  const IntroVideoPage({super.key, required this.is_loggedIn});

  @override
  State<IntroVideoPage> createState() => _IntroVideoPageState();
}

class _IntroVideoPageState extends State<IntroVideoPage>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _controller;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  bool _isVideoEnded = false;
  @override
  void initState() {
    super.initState();
    setCofig();
  }

  setCofig() async {
    _controller = VideoPlayerController.asset(VideoAssets.intro_video)
      ..initialize().then((_) {
        setState(
            () {}); // Ensure the first frame is shown after the video is initialized
        _controller.play(); // Play the video
      })
      ..addListener(checkVideo);
    // Initialize animation controller and fade animation
    _animationController =
        AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    _fadeAnimation =
        Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);
  }

  void checkVideo() {
    // Check if video has finished playing
    if (_controller.value.position == _controller.value.duration) {
      // if (!_isVideoEnded) {
      setState(() {
        _isVideoEnded = true;
        _animationController.forward();
      }); // Start the fade animation
      // }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
            kblack,
            kwhite,
            kwhite,
          ])),
      child: Scaffold(
        backgroundColor: transparent,
        body: SafeArea(
          child: Center(
            child: AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: _controller.value.isInitialized
                  ? VideoPlayer(_controller)
                  : Center(child: CircularProgressIndicator.adaptive()),
            ),
          ),
        ),
        // Stack(
        //   children: [
        //     _controller.value.isInitialized
        //         ? Container(
        //             height: _controller.value.size.height,
        //             width: _controller.value.size.height,
        //             child: AspectRatio(
        //               aspectRatio: _controller.value.aspectRatio,
        //               child: VideoPlayer(_controller),
        //             ),
        //           )
        //         : CircularProgressIndicator.adaptive(),
        //     Align(
        //       alignment: Alignment.bottomCenter,
        //       child:
        //     ),
        //   ],
        // ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: FadeTransition(
          opacity: _fadeAnimation,
          child: Visibility(
            visible: _isVideoEnded,
            child: Bounceable(
              onTap: () {
                buttonOntapDelayMethod(ontap: () async {
                  final sharePref = await SharedPreferences.getInstance();

                  await sharePref.setBool("is_intro_viewed", true);
                  if (widget.is_loggedIn) {
                    Get.offAll(() => RootPage());
                  } else {
                    Get.offAll(() => LoginPage());
                  }
                });
              },
              child: Container(
                margin: EdgeInsets.only(bottom: 80),
                height: 92,
                width: 92,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.7),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.chevron_right_outlined,
                  color: kblack,
                  size: 45,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
