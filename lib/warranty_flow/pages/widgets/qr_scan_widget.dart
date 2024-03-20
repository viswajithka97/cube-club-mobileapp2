// ignore_for_file: deprecated_member_use

import 'dart:developer';
import 'dart:io';

import 'package:Dopamine.fit/core/constants.dart';
import 'package:Dopamine.fit/warranty_flow/controller/cube_warranty_controller.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class QRScanPage extends StatefulWidget {
  const QRScanPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _QRScanPageState();
}

class _QRScanPageState extends State<QRScanPage> {
  final productController = Get.find<CubeWarrantyController>();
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

  getUrl() async {
    if (productController.qrCodeLink.value.isNotEmpty) {
      final url = await findRedirectUrl(productController.qrCodeLink.value);
      log(url);
      if (url.isNotEmpty) {
        productController.qrCodeLink.value = url;

        log("not empty");
        final code = productController.qrCodeLink.value.split("=").last;
        log(productController.sku_code.value);
        log(productController.ean_code.value);
        log(code);
        if (code == productController.sku_code.value ||
            code == productController.ean_code.value) {
          log("sku code is equal");
          productController.addProductDetails();
          Get.back(result: true);
          Get.back(result: true);
        } else {
          log("not equal");
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return MisMatchpopup();
            },
          );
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
    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
          borderColor: Colors.red,
          borderRadius: 10,
          borderLength: 30,
          borderWidth: 10,
          cutOutSize: scanArea),
      onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
    );
  }

  void _onQRViewCreated(QRViewController controller) async {
    setState(() {
      this.controller = controller;
    });
    controller.scannedDataStream.listen(
      (scanData) async {
        result = scanData;
        log(result!.code.toString());
        if (result!.code!.isNotEmpty) {
          productController.qrCodeLink.value = result!.code.toString();
        }
        if (is_scanned == false) {
          getUrl();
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
