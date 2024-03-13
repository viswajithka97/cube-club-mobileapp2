// ignore_for_file: deprecated_member_use, avoid_print

import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';

import '../../core/constants.dart';
import '../../root_page/pages/root_page.dart';
import '../controller/activity_controller.dart';

class CameraVideoPage extends StatefulWidget {
  const CameraVideoPage(
      {super.key, this.isFromActivityDose = false, this.pageController});

  final bool isFromActivityDose;
  final PageController? pageController;

  @override
  State<CameraVideoPage> createState() {
    return _CameraVideoPageState();
  }
}

void _logError(String code, String? message) {
  print('Error: $code${message == null ? '' : '\nError Message: $message'}');
}

class _CameraVideoPageState extends State<CameraVideoPage>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  final activityController = Get.find<ActivityController>();
  CameraController? controller;
  bool enableAudio = true;
  XFile? imageFile;
  VideoPlayerController? videoController;
  XFile? videoFile;
  VoidCallback? videoPlayerListener;

  double _baseScale = 1.0;
  double _currentScale = 1.0;
  late AnimationController _exposureModeControlRowAnimationController;
  late AnimationController _flashModeControlRowAnimationController;
  late AnimationController _focusModeControlRowAnimationController;
  double _maxAvailableZoom = 1.0;
  double _minAvailableZoom = 1.0;
  int _pointers = 0;

  // #docregion AppLifecycle
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? cameraController = controller;

    // App state changed before we got the chance to initialize.
    if (cameraController == null || !cameraController.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      cameraController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initializeCameraController(cameraController.description);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _flashModeControlRowAnimationController.dispose();
    _exposureModeControlRowAnimationController.dispose();
    controller!.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _flashModeControlRowAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _exposureModeControlRowAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _focusModeControlRowAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    // _focusModeControlRowAnimation = CurvedAnimation(
    //   parent: _focusModeControlRowAnimationController,
    //   curve: Curves.easeInCubic,
    // );
    _initializeCameraController(cameras[0]);
  }

  String timestamp() => DateTime.now().millisecondsSinceEpoch.toString();

  void showInSnackBar(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void onViewFinderTap(TapDownDetails details, BoxConstraints constraints) {
    if (controller == null) {
      return;
    }

    final CameraController cameraController = controller!;

    final Offset offset = Offset(
      details.localPosition.dx / constraints.maxWidth,
      details.localPosition.dy / constraints.maxHeight,
    );
    cameraController.setExposurePoint(offset);
    cameraController.setFocusPoint(offset);
  }

  Future<void> onNewCameraSelected(CameraDescription cameraDescription) async {
    if (controller != null) {
      return controller!.setDescription(cameraDescription);
    } else {
      return _initializeCameraController(cameraDescription);
    }
  }

  void onTakePictureButtonPressed() async {
    final CameraController? cameraController = controller;

    final currentCamera = cameraController!.description;

    takePicture().then((XFile? imgFile) async {
      String path = "";
      if (mounted) {
        setState(() {
          imageFile = imgFile;
        });

        if (currentCamera.lensDirection == CameraLensDirection.front) {
          path = await flipAndSaveImage(imgFile!.path) ?? "";
        } else {
          path = imgFile!.path;
        }

        if (path != "") {
          // showInSnackBar('Picture saved to ${file.path}');
          // final CroppedFile? croppedFile = await ImageCropper().cropImage(
          //   sourcePath: path,
          //   aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
          //   aspectRatioPresets: [
          //     CropAspectRatioPreset.square,
          //     CropAspectRatioPreset.ratio3x2,
          //     CropAspectRatioPreset.original,
          //     CropAspectRatioPreset.ratio4x3,
          //     CropAspectRatioPreset.ratio16x9
          //   ],
          //   uiSettings: [
          //     AndroidUiSettings(
          //         toolbarTitle: 'Crop',
          //         toolbarColor: Colors.deepOrange,
          //         toolbarWidgetColor: Colors.white,
          //         initAspectRatio: CropAspectRatioPreset.square,
          //         lockAspectRatio: false),
          //     IOSUiSettings(
          //       title: 'Crop',
          //       cancelButtonTitle: "Delete",
          //       rotateClockwiseButtonHidden: false,
          //     ),
          //   ],
          // );
          // log("crop_image${croppedFile!.path}");
          // final Directory extDir = await getTemporaryDirectory();
          // final testDir = await Directory(
          //   '${extDir.path}/dopamine/camera',
          // ).create(recursive: true);

          // final String newPath =
          //     '${testDir.path}/${ActivityController.individualWorkOutId.value}/${DateTime.now().millisecondsSinceEpoch}.jpg';

          // final size = await ActivityController.getFileSize(croppedFile.path);
          // log("file size before compression $size");
          // final file = await ActivityController.compressImage(
          //   croppedFile.path,
          //   newPath,
          // );

          // log(file.path);

          // ActivityController.proofsClicked
          //     .add(ProofClicked(path: file.path, type: "image"));
          // ActivityController.update(["proofs"]);
          // await ActivityController.uploadWorkOutproof(
          //     path: file.path,
          //     workoutId: ActivityController.individualWorkOutId.value,
          //     index: ActivityController.proofIndex.value,
          //     activityId: ActivityController.selectedActivityModelList.isNotEmpty
          //         ? ActivityController
          //             .selectedActivityModelList[
          //                 ActivityController.activityCount]
          //             .activityId
          //         : 0,
          //     extension: path.split(".").last,
          //     type: "image");
          // print("Isssss${widget.isFromActivityDose}");
          // if (widget.isFromActivityDose == true) {
          //   ActivityController.getCompletedWorkOutProof(
          //       workOutId: ActivityController.individualWorkOutId.value);

          //   ActivityController.getOngoingWorkoutStats(
          //       workOutId: ActivityController.individualWorkOutId.value);

          //   ActivityController.update();
          // }
        }
      }
    });
  }

  void onFlashModeButtonPressed() {
    if (_flashModeControlRowAnimationController.value == 1) {
      _flashModeControlRowAnimationController.reverse();
    } else {
      _flashModeControlRowAnimationController.forward();
      _exposureModeControlRowAnimationController.reverse();
      _focusModeControlRowAnimationController.reverse();
    }
  }

  void onExposureModeButtonPressed() {
    if (_exposureModeControlRowAnimationController.value == 1) {
      _exposureModeControlRowAnimationController.reverse();
    } else {
      _exposureModeControlRowAnimationController.forward();
      _flashModeControlRowAnimationController.reverse();
      _focusModeControlRowAnimationController.reverse();
    }
  }

  void onFocusModeButtonPressed() {
    if (_focusModeControlRowAnimationController.value == 1) {
      _focusModeControlRowAnimationController.reverse();
    } else {
      _focusModeControlRowAnimationController.forward();
      _flashModeControlRowAnimationController.reverse();
      _exposureModeControlRowAnimationController.reverse();
    }
  }

  void onAudioModeButtonPressed() {
    enableAudio = !enableAudio;
    if (controller != null) {
      onNewCameraSelected(controller!.description);
    }
  }

  Future<void> onCaptureOrientationLockButtonPressed() async {
    try {
      if (controller != null) {
        final CameraController cameraController = controller!;
        if (cameraController.value.isCaptureOrientationLocked) {
          await cameraController.unlockCaptureOrientation();
          showInSnackBar('Capture orientation unlocked');
        } else {
          await cameraController.lockCaptureOrientation();
          showInSnackBar(
              'Capture orientation locked to ${cameraController.value.lockedCaptureOrientation.toString().split('.').last}');
        }
      }
    } on CameraException catch (e) {
      _showCameraException(e);
    }
  }

  Future<String?> flipAndSaveImage(String originalImagePath) async {
    try {
      img.Image? flippedImage = await flipImageHorizontal(originalImagePath);
      if (flippedImage != null) {
        String newPath = await _generateNewFilePath(originalImagePath);
        return await saveImage(flippedImage, newPath);
      }
    } catch (e) {
      print("Error flipping image: $e");
      return null;
    }
    return null;
  }

  Future<img.Image?> flipImageHorizontal(String imagePath) async {
    File imgFile = File(imagePath);
    Uint8List imageBytes = await imgFile.readAsBytes();
    img.Image? image = img.decodeImage(imageBytes);
    return image != null ? img.flipHorizontal(image) : null;
  }

  Future<String?> saveImage(img.Image image, String filePath) async {
    File file = File(filePath);
    await file.writeAsBytes(img.encodeJpg(image));
    return file.path;
  }

  void onSetFlashModeButtonPressed(FlashMode mode) {
    setFlashMode(mode).then((_) {
      if (mounted) {
        setState(() {});
      }
      showInSnackBar('Flash mode set to ${mode.toString().split('.').last}');
    });
  }

  void onSetExposureModeButtonPressed(ExposureMode mode) {
    setExposureMode(mode).then((_) {
      if (mounted) {
        setState(() {});
      }
      showInSnackBar('Exposure mode set to ${mode.toString().split('.').last}');
    });
  }

  void onSetFocusModeButtonPressed(FocusMode mode) {
    setFocusMode(mode).then((_) {
      if (mounted) {
        setState(() {});
      }
      showInSnackBar('Focus mode set to ${mode.toString().split('.').last}');
    });
  }

  void onVideoRecordButtonPressed() {
    startVideoRecording().then((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  void onStopButtonPressed() {
    stopVideoRecording().then((XFile? file) async {
      if (mounted) {
        setState(() {});
      }
      if (file != null) {
        // final compressedPath =
        //     await ActivityController.compressVideo(path: file.path);
        // ActivityController.proofsClicked
        //     .add(ProofClicked(path: compressedPath, type: "video"));
        // ActivityController.update(["proofs"]);
        // await ActivityController.uploadWorkOutproof(
        //   path: compressedPath,
        //   workoutId: ActivityController.individualWorkOutId.value,
        //   index: ActivityController.proofIndex.value,
        //   activityId: ActivityController.selectedActivityModelList.isNotEmpty
        //       ? ActivityController
        //           .selectedActivityModelList[ActivityController.activityCount]
        //           .activityId
        //       : 0,
        //   type: "video",
        //   extension: file.path.split(".").last,
        // );

        videoFile = file;
      }
    });
  }

  Future<void> onPausePreviewButtonPressed() async {
    final CameraController? cameraController = controller;

    if (cameraController == null || !cameraController.value.isInitialized) {
      showInSnackBar('Error: select a camera first.');
      return;
    }

    if (cameraController.value.isPreviewPaused) {
      await cameraController.resumePreview();
    } else {
      await cameraController.pausePreview();
    }

    if (mounted) {
      setState(() {});
    }
  }

  void onPauseButtonPressed() {
    pauseVideoRecording().then((_) {
      if (mounted) {
        setState(() {});
      }
      showInSnackBar('Video recording paused');
    });
  }

  void onResumeButtonPressed() {
    resumeVideoRecording().then((_) {
      if (mounted) {
        setState(() {});
      }
      showInSnackBar('Video recording resumed');
    });
  }

  Future<void> startVideoRecording() async {
    final CameraController? cameraController = controller;

    if (cameraController == null || !cameraController.value.isInitialized) {
      showInSnackBar('Error: select a camera first.');
      return;
    }

    if (cameraController.value.isRecordingVideo) {
      // A recording is already started, do nothing.
      return;
    }

    try {
      await cameraController.startVideoRecording();
    } on CameraException catch (e) {
      _showCameraException(e);
      return;
    }
  }

  Future<XFile?> stopVideoRecording() async {
    final CameraController? cameraController = controller;

    if (cameraController == null || !cameraController.value.isRecordingVideo) {
      return null;
    }

    try {
      return cameraController.stopVideoRecording();
    } on CameraException catch (e) {
      _showCameraException(e);
      return null;
    }
  }

  Future<void> pauseVideoRecording() async {
    final CameraController? cameraController = controller;

    if (cameraController == null || !cameraController.value.isRecordingVideo) {
      return;
    }

    try {
      await cameraController.pauseVideoRecording();
    } on CameraException catch (e) {
      _showCameraException(e);
      rethrow;
    }
  }

  Future<void> resumeVideoRecording() async {
    final CameraController? cameraController = controller;

    if (cameraController == null || !cameraController.value.isRecordingVideo) {
      return;
    }

    try {
      await cameraController.resumeVideoRecording();
    } on CameraException catch (e) {
      _showCameraException(e);
      rethrow;
    }
  }

  Future<void> setFlashMode(FlashMode mode) async {
    if (controller == null) {
      return;
    }

    try {
      await controller!.setFlashMode(mode);
    } on CameraException catch (e) {
      _showCameraException(e);
      rethrow;
    }
  }

  Future<void> setExposureMode(ExposureMode mode) async {
    if (controller == null) {
      return;
    }

    try {
      await controller!.setExposureMode(mode);
    } on CameraException catch (e) {
      _showCameraException(e);
      rethrow;
    }
  }

  Future<void> setExposureOffset(double offset) async {
    if (controller == null) {
      return;
    }

    setState(() {
      // _currentExposureOffset = offset;
    });
    try {
      offset = await controller!.setExposureOffset(offset);
    } on CameraException catch (e) {
      _showCameraException(e);
      rethrow;
    }
  }

  Future<void> setFocusMode(FocusMode mode) async {
    if (controller == null) {
      return;
    }

    try {
      await controller!.setFocusMode(mode);
    } on CameraException catch (e) {
      _showCameraException(e);
      rethrow;
    }
  }

  Future<XFile?> takePicture() async {
    final CameraController? cameraController = controller;
    if (cameraController == null || !cameraController.value.isInitialized) {
      showInSnackBar('Error: select a camera first.');
      return null;
    }

    if (cameraController.value.isTakingPicture) {
      // A capture is already pending, do nothing.
      return null;
    }

    try {
      final XFile file = await cameraController.takePicture();
      return file;
    } on CameraException catch (e) {
      _showCameraException(e);
      return null;
    }
  }

  Align _gridWidget() {
    return Align(
      alignment: Alignment.center,
      child: Obx(
        () {
          return activityController.isVideoSelected.value == false
              ? Padding(
                  padding: const EdgeInsets.only(bottom: 140),
                  child: Image.asset(UploadAssets.cameraGridLine),
                )
              : const SizedBox();
        },
      ),
    );
  }

  Widget _recWidget() {
    final CameraController? cameraController = controller;
    return cameraController!.value.isRecordingVideo
        ? Positioned(
            right: 10,
            top: kToolbarHeight - 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: kradius6,
                border: Border.all(color: Colors.red, width: 1),
              ),
              child: const Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    BlinkingWidget(),
                    kwidth10,
                    Text(
                      "REC",
                      style: TextStyle(
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        : const SizedBox();
  }

  /// Display the preview from the camera (or a message if the preview is not available).
  Widget _cameraPreviewWidget() {
    // final CameraController? cameraController = controller;

    return Listener(
      onPointerDown: (_) => _pointers++,
      onPointerUp: (_) => _pointers--,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: CameraPreview(
          controller!,
          child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onScaleStart: _handleScaleStart,
              onScaleUpdate: _handleScaleUpdate,
              onTapDown: (TapDownDetails details) =>
                  onViewFinderTap(details, constraints),
            );
          }),
        ),
      ),
    );
  }

  void _handleScaleStart(ScaleStartDetails details) {
    _baseScale = _currentScale;
  }

  Future<void> _handleScaleUpdate(ScaleUpdateDetails details) async {
    // When there are not exactly two fingers on screen don't scale
    if (controller == null || _pointers != 2) {
      return;
    }

    _currentScale = (_baseScale * details.scale)
        .clamp(_minAvailableZoom, _maxAvailableZoom);

    await controller!.setZoomLevel(_currentScale);
  }

  /// Display the thumbnail of the captured image or video.
  Widget _thumbnailWidget() {
    final VideoPlayerController? localVideoController = videoController;

    return Expanded(
      child: Align(
        alignment: Alignment.centerRight,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (localVideoController == null && imageFile == null)
              Container()
            else
              SizedBox(
                width: 64.0,
                height: 64.0,
                child: (localVideoController == null)
                    ? (
                        // The captured image on the web contains a network-accessible URL
                        // pointing to a location within the browser. It may be displayed
                        // either with Image.network or Image.memory after loading the image
                        // bytes to memory.
                        kIsWeb
                            ? Image.network(imageFile!.path)
                            : Image.file(File(imageFile!.path)))
                    : Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.pink)),
                        child: Center(
                          child: AspectRatio(
                              aspectRatio:
                                  localVideoController.value.aspectRatio,
                              child: VideoPlayer(localVideoController)),
                        ),
                      ),
              ),
          ],
        ),
      ),
    );
  }

  /// Display the control bar with buttons to take pictures and record videos.
  Widget _captureControlRowWidget() {
    final CameraController? cameraController = controller;

    return Obx(() {
      return Column(
        children: [
          // ActivityController.isVideoSelected.value == false
          //     ? Padding(
          //         padding: const EdgeInsets.symmetric(horizontal: 16),
          //         child: Row(
          //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //           children: [
          //             GestureDetector(
          //               onTap: () {
          //                 _switchCamera(cameraController);
          //               },
          //               child: Container(
          //                 height: 50,
          //                 width: 50,
          //                 padding: const EdgeInsets.all(6),
          //                 decoration: BoxDecoration(
          //                     color: kwhite.withOpacity(0.2),
          //                     // borderRadius: kradius8,
          //                     shape: BoxShape.circle),
          //                 child:
          //                     SvgPicture.asset("images/camera-switch-icon.svg"),
          //               ),
          //             ),
          //             Container(
          //               height: 75,
          //               width: 75,
          //               padding: const EdgeInsets.all(8),
          //               decoration: BoxDecoration(
          //                   color: kwhite.withOpacity(0.2),
          //                   shape: BoxShape.circle),
          //               child: Bounceable(
          //                 onTap: cameraController != null &&
          //                         cameraController.value.isInitialized &&
          //                         !cameraController.value.isRecordingVideo
          //                     ? onTakePictureButtonPressed
          //                     : null,
          //                 child: Container(
          //                   decoration: BoxDecoration(
          //                     color: kwhite,
          //                     shape: BoxShape.circle,
          //                     border: Border.all(color: kwhite, width: 2),
          //                   ),
          //                 ),
          //               ),
          //             ),
          //             const SizedBox(
          //               height: 50,
          //               width: 50,
          //             )
          //           ],
          //         ),
          //       )
          //     :
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    _switchCamera(cameraController);
                  },
                  child: Container(
                    height: 50,
                    width: 50,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                        color: kwhite.withOpacity(0.2),
                        // borderRadius: kradius8,
                        shape: BoxShape.circle),
                    child: SvgPicture.asset("images/camera-switch-icon.svg"),
                  ),
                ),
                Container(
                  height: 70,
                  width: 70,
                  padding: EdgeInsets.all(
                      cameraController!.value.isRecordingVideo ? 8 : 20),
                  decoration: BoxDecoration(
                      color: cameraController.value.isRecordingVideo == false
                          ? kwhite
                          : Colors.red.withOpacity(0.2),
                      shape: BoxShape.circle),
                  child: Bounceable(
                    onTap: () {
                      // if (cameraController.value.isRecordingVideo ==
                      //     false) {
                      if (cameraController.value.isInitialized &&
                          !cameraController.value.isRecordingVideo) {
                        onVideoRecordButtonPressed();
                      } else if (cameraController.value.isInitialized &&
                          cameraController.value.isRecordingVideo == true) {
                        log("pressed stop");
                        onStopButtonPressed();
                        // }
                      }
                      setState(() {});
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                        border: Border.all(color: kwhite, width: 2),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 50,
                  width: 50,
                )
              ],
            ),
          ),
        ],
      );
    });
  }

  void _switchCamera(CameraController? cameraController) {
    final currentCamera = cameraController!.description;

    switch (currentCamera.lensDirection) {
      case CameraLensDirection.back:
        onNewCameraSelected(cameras[1]);
        break;
      case CameraLensDirection.front:
        onNewCameraSelected(cameras[0]);
        break;
      default:
        onNewCameraSelected(cameras[0]);
    }
  }

  Future<void> _initializeCameraController(
    CameraDescription cameraDescription,
  ) async {
    final CameraController cameraController = CameraController(
      cameraDescription,
      kIsWeb ? ResolutionPreset.max : ResolutionPreset.veryHigh,
      enableAudio: enableAudio,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    controller = cameraController;

    // If the controller is updated then update the UI.
    cameraController.addListener(() {
      if (mounted) {
        setState(() {});
      }
      if (cameraController.value.hasError) {
        showInSnackBar(
            'Camera error ${cameraController.value.errorDescription}');
      }
    });

    try {
      await cameraController.initialize();
      await Future.wait(<Future<Object?>>[
        cameraController
            .getMaxZoomLevel()
            .then((double value) => _maxAvailableZoom = value),
        cameraController
            .getMinZoomLevel()
            .then((double value) => _minAvailableZoom = value),
      ]);
    } on CameraException catch (e) {
      switch (e.code) {
        case 'CameraAccessDenied':
          showInSnackBar('You have denied camera access.');
          break;
        case 'CameraAccessDeniedWithoutPrompt':
          // iOS only
          showInSnackBar('Please go to Settings app to enable camera access.');
          break;
        case 'CameraAccessRestricted':
          // iOS only
          showInSnackBar('Camera access is restricted.');
          break;
        case 'AudioAccessDenied':
          showInSnackBar('You have denied audio access.');
          break;
        case 'AudioAccessDeniedWithoutPrompt':
          // iOS only
          showInSnackBar('Please go to Settings app to enable audio access.');
          break;
        case 'AudioAccessRestricted':
          // iOS only
          showInSnackBar('Audio access is restricted.');
          break;
        default:
          _showCameraException(e);
          break;
      }
    }

    if (mounted) {
      setState(() {});
    }
  }

  Future<String> _generateNewFilePath(String originalPath) async {
    final directory = await getApplicationDocumentsDirectory();
    String fileName = 'flipped_${DateTime.now().millisecondsSinceEpoch}.jpg';
    return '${directory.path}/$fileName';
  }

  void _showCameraException(CameraException e) {
    _logError(e.code, e.description);
    showInSnackBar('Error: ${e.code}\n${e.description}');
  }

  // #enddocregion AppLifecycle

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kblack,
      // appBar: AppBar(
      //   systemOverlayStyle: appbarLightOverlay,
      //   backgroundColor: kblack,
      //   leading:
      // ),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              margin: const EdgeInsets.only(bottom: 150),
              // height: widget.isFromActivityDose == false
              //     ? Get.height / 1.8
              //     : Get.height / 1.5,
              // width: Get.width,
              child: _cameraPreviewWidget(),
            ),
          ),
          Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _captureControlRowWidget(),
                  kheight40,
                  PhotoVideoWidget(),
                  kheight10,
                  ImageVideoPreview(),
                  kheight10,
                ],
              )),
          // _modeControlRowWidget(),

          _gridWidget(),
          _recWidget(),

          Align(
            alignment: Alignment.topLeft,
            child: widget.isFromActivityDose == false
                ? const SizedBox()
                : Padding(
                    padding: const EdgeInsets.only(
                        left: 8.0, top: kToolbarHeight - 5),
                    child: IconButton(
                      onPressed: () async {
                        Get.back(result: true);
                      },
                      icon: const Icon(
                        Icons.chevron_left_outlined,
                        color: kwhite,
                        size: 39,
                      ),
                    ),
                  ),
          ),

          Align(
            alignment: Alignment.topLeft,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.arrow_back_ios_outlined,
              ),
            ),
          )
        ],
      ),
    );
  }
}

class ImageVideoPreview extends StatelessWidget {
  ImageVideoPreview({
    super.key,
  });

  final controller = Get.find<ActivityController>();

  _buildMedia({required String path, required String type}) {
    switch (type) {
      case "image":
        return ClipRRect(
          borderRadius: kradius6,
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: FileImage(
                    File(path),
                  ),
                  fit: BoxFit.cover),
            ),
          ),
        );
      case "video":
        return Stack(
          children: [
            Ink(
              child: ClipRRect(
                  borderRadius: kradius6,
                  child: VideoPlayer(
                      VideoPlayerController.file(File(path))..initialize())),
            ),
            Align(
                alignment: Alignment.center,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: kblack.withOpacity(0.5),
                  ),
                  child: const Icon(
                    Icons.play_arrow,
                    color: kwhite,
                    size: 20,
                  ),
                )),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ActivityController>(
        id: "proofs",
        builder: (con) {
          return Container(
            height: 55,
            margin: const EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: 22,
            ),
            width: Get.width,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  Get.to(
                      () => PreviewWidget(
                            controller: controller,
                            index: index,
                          ),
                      fullscreenDialog: true);
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: kwhite, width: 1.5),
                    borderRadius: kradius6,
                  ),
                  height: 55,
                  width: 50,
                  child: _buildMedia(
                    path: controller.proofsClicked[index].path,
                    type: controller.proofsClicked[index].type,
                  ),
                ),
              ),
              separatorBuilder: (context, index) => kwidth6,
              itemCount: controller.proofsClicked.length,
            ),
          );
        });
  }
}

class PreviewWidget extends StatelessWidget {
  const PreviewWidget({
    super.key,
    required this.controller,
    required this.index,
  });

  final ActivityController controller;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kblack,
      // extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: transparent,
      ),
      body: controller.proofsClicked[index].type == "video"
          ? MiniVideoPlayer(
              filePath: controller.proofsClicked[index].path,
              isOpened: true,
            )
          : Center(
              child: Container(
                margin: const EdgeInsets.only(bottom: 100),
                height: Get.height / 2,
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                        image: FileImage(
                          File(controller.proofsClicked[index].path),
                        ),
                        fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
    );
  }
}

class PhotoVideoWidget extends StatelessWidget {
  PhotoVideoWidget({
    super.key,
  });

  final controller = Get.find<ActivityController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Bounceable(
              onTap: () {
                controller.update(["proofs"]);
                controller.isVideoSelected.value = false;
              },
              child: Container(
                height: 26,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                    borderRadius: kradius6,
                    color: controller.isVideoSelected.value == true
                        ? null
                        : kwhite.withOpacity(0.3)),
                child: const Center(
                  child: Text(
                    'Photo',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.48,
                    ),
                  ),
                ),
              ),
            ),
            kwidth20,
            Bounceable(
              onTap: () {
                controller.update(["proofs"]);
                controller.isVideoSelected.value = true;
              },
              child: Container(
                height: 26,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                    borderRadius: kradius6,
                    color: controller.isVideoSelected.value == false
                        ? null
                        : kwhite.withOpacity(0.3)),
                child: const Center(
                  child: Text(
                    'Video',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.48,
                    ),
                  ),
                ),
              ),
            )
          ],
        ));
  }
}

class BlinkingWidget extends StatefulWidget {
  const BlinkingWidget({super.key});

  @override
  _BlinkingWidgetState createState() => _BlinkingWidgetState();
}

class _BlinkingWidgetState extends State<BlinkingWidget>
    with SingleTickerProviderStateMixin {
  AnimationController? _animationController;

  @override
  void dispose() {
    _animationController!.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 450));
    _animationController!.repeat(reverse: true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animationController!,
      child: Container(
        decoration:
            const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
        height: 8,
        width: 8,
      ),
    );
  }
}

class MiniVideoPlayer extends StatefulWidget {
  const MiniVideoPlayer(
      {super.key, required this.filePath, this.isOpened = false});

  final String filePath;
  final bool isOpened;

  @override
  State<StatefulWidget> createState() {
    return _MiniVideoPlayer();
  }
}

class _MiniVideoPlayer extends State<MiniVideoPlayer> {
  VideoPlayerController? _controller;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(File(widget.filePath));
  }

  @override
  Widget build(BuildContext context) {
    return VideoPlayer(
      _controller!
        ..initialize()
        ..play(),
    );
  }
}
