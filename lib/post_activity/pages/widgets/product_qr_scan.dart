// ignore_for_file: deprecated_member_use

import 'dart:developer';
import 'dart:io';

import 'package:Dopamine.fit/core/constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

import '../../controller/activity_controller.dart';
import '../post_activity_page.dart';

class ProductQRScan extends StatefulWidget {
  const ProductQRScan({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ProductQRScanState();
}

class _ProductQRScanState extends State<ProductQRScan> {
  final activityController = Get.put(ActivityController(), permanent: true);
  Barcode? result;
  QRViewController? controller;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  // In order to get hot reload to work we need to pause the camera if the platform
  // is android, or resume the camera if the platform is iOS.
  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller!.pauseCamera();
    }
    controller!.resumeCamera();
  }

  bool is_scanned = false;
  bool is_fetching = false;

  getUrl(String link) async {
    if (link.isNotEmpty) {
      final url = await findRedirectUrl(link);
      log(url);
      if (url.isNotEmpty) {
        final type = url.split("/").last;
        final productId = type.split("productId=").last;
        final typeee = type.split("type=").last;
        final postType = typeee.split("").first;

        log(productId);
        if (productId.isNotEmpty) {
          if (postType == "activity") {
            activityController.product_id.value = productId;
            activityController.getProductDetailsById();
            Get.off(() => PostActivityPage(), transition: Transition.cupertino);
          } else {
            Get.back();
          }
        } else {
          log("no code available");
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Expanded(flex: 4, child: _buildQrView(context)),
        ],
      ),
    );
  }

  Widget _buildQrView(BuildContext context) {
    // For this example we check how width or tall the device is and change the scanArea and overlay accordingly.
    var scanArea = (MediaQuery.of(context).size.width < 400 ||
            MediaQuery.of(context).size.height < 400)
        ? 300.0
        : 300.0;
    // To ensure the Scanner view is properly sizes after rotation
    // we need to listen for Flutter SizeChanged notification and update controller
    return Stack(
      children: [
        QRView(
          key: qrKey,
          onQRViewCreated: _onQRViewCreated,
          overlay: QrScannerOverlayShape(
              borderColor: Colors.red,
              borderRadius: 10,
              borderLength: 30,
              borderWidth: 10,
              cutOutSize: scanArea),
          onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
        ),
        is_fetching
            ? Center(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: kradius4,
                    color: kwhite,
                  ),
                  height: 50,
                  width: 50,
                  child: CircularProgressIndicator.adaptive(),
                ),
              )
            : SizedBox()
      ],
    );
  }

  void _onQRViewCreated(QRViewController controller) async {
    setState(() {
      this.controller = controller;
    });
    controller.scannedDataStream.listen(
      (scanData) async {
        setState(() {
          is_fetching = true;
        });
        result = scanData;
        log(result!.code.toString());
        if (result!.code!.isNotEmpty) {
          final qr_link = result!.code.toString();
          if (is_scanned == false) {
            getUrl(qr_link);
          }
        }

        setState(() {
          is_scanned = true;
        });
      },
    );
  }

  Future<String> findRedirectUrl(String url) async {
    Dio dio = Dio();
    try {
      final response = await dio.get(url);
      // The final URL after redirects
      print("Final URL: ${response.realUri}");
      return response.realUri.toString();
    } catch (e) {
      print("Error: $e");
    }
    return "";
  }

  void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    log('${DateTime.now().toIso8601String()}_onPermissionSet $p');
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('no Permission')),
      );
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}

class MisMatchpopup extends StatelessWidget {
  const MisMatchpopup({
    Key? key,
  }) : super(key: key);

  dialogContent(BuildContext context) {
    return Container(
      width: Get.width,
      padding: EdgeInsets.only(bottom: 16, top: 33),
      decoration: BoxDecoration(
        color: kwhite,
        shape: BoxShape.rectangle,
        borderRadius: kradius12,
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10.0,
            offset: Offset(0.0, 10.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min, // To make the card compact
        children: [
          Container(
            // margin: EdgeInsets.only(top: 33),
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: misMatchPopupColor,
            ),
            child: Icon(
              Icons.close,
              color: kwhite,
              size: 30,
            ),
          ),
          kheight15,
          Text(
            "Mismatch",
            style: TextStyle(
              fontSize: 24,
              color: misMatchPopupColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          kheight12,
          Text(
            "The scanned QR code does not match the selected product. Please try again.",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
          kheight30,
          GestureDetector(
            onTap: () {
              Get.back();
              Get.back();
            },
            child: Container(
              width: Get.width,
              height: 50,
              margin: EdgeInsets.symmetric(horizontal: 29),
              decoration: BoxDecoration(
                color: kblack,
                borderRadius: BorderRadius.circular(4),
              ),
              alignment: Alignment.center,
              child: Text(
                "Try Again",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: primaryColor,
                  fontSize: 14,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: dialogContent(context),
    );
  }
}
