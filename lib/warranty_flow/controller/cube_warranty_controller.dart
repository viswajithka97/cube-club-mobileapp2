import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../utils/api_services.dart';
import '../../utils/common_widgets.dart';
import '../model/full_product_model.dart';
import '../model/my_products_model.dart';
import '../model/product_videos_model.dart';

class CubeWarrantyController extends GetxController {
  List<FullProductListModel> fullProductListModel = [];
  List<FullProductListModel> searchProductListModel = [];
  List<ProductVideos> productVideos = [];

  List<MyproductsModel> myproductsModel = [];
  final userController = Get.find<UserController>();

  var selectedValue = "".obs;
  var categorySkuCode = "".obs;
  var ean_code = "".obs;

  var isWebPageLoading = false.obs;

  String invoiceType = "";
  bool containsFAQ = false;
  bool containsDemo = false;
  bool containsPromo = false;

  FilePickerResult? result;

  Future getMyProducts() async {
    var payload = {
      "api_name": "userProdInvoice",
      "user_id": userController.user.value.userId,
      "is_fetch": 1,
      "is_mobile": 1,
    };
    log("getMyProducts+payload" + payload.toString());
    update();
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: '/api/v1/dashboard/userProdInvoice',
        params: payload,
      );
      if (response != null) {
        log("getMyProducts_res" + response.toString());
        final jsonMap = json.decode(response);
        myproductsModel = List<MyproductsModel>.from(
          jsonMap["data"].map(
            (x) => MyproductsModel.fromJson(x),
          ),
        );
        update();
      }
    } catch (e) {}
  }

  Future getAllProducts() async {
    var payload = {
      "api_name": "addProductDetails",
      "is_mobile": 1,
    };
    log(payload.toString());
    update();
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: '/api/v1/dashboard/addProductDetails',
        params: payload,
      );
      if (response != null) {
        log(response.toString());
        final jsonMap = json.decode(response);
        fullProductListModel = List<FullProductListModel>.from(
          jsonMap["data"].map(
            (x) => FullProductListModel.fromJson(x),
          ),
        );
        searchProductListModel = fullProductListModel;
        update(["viewProducts"]);
      }
    } catch (e) {}
  }

  var invoicepath = "".obs;

  final ImagePicker picker = ImagePicker();

  Future getFile({
    required String filetype,
    required String skuCode,
    required int productId,
    required String eanCode,
  }) async {
    if (filetype == 'images') {
      result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
        dialogTitle: 'Select a file',
        allowCompression: true,
      );
      invoicepath.value = result!.paths[0].toString();
      invoiceType = "Gallery_image.jpg";
      update(["id"]);
      log("gallery " + invoicepath.value);
    } else if (filetype == "camera") {
      final res = await picker.pickImage(source: ImageSource.camera);

      invoicepath.value = res!.path.toString();
      invoiceType = "Camera_image.jpg";
      update(["id"]);
      log("camera " + invoicepath.value);
    } else {
      result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowMultiple: false,
        dialogTitle: 'Select a file',
        allowedExtensions: ['pdf'],
        allowCompression: true,
      );
      invoicepath.value = result!.paths[0].toString();
      invoiceType = "Invoice.pdf";
      update(["id"]);
      log("pdf " + invoicepath.value);
    }

    uploadInvoice(skuCode: skuCode, file: invoicepath.value, eanCode: eanCode);
    return true;
  }

  Future uploadInvoice({
    required String skuCode,
    required String? file,
    required String eanCode,
    int invoiceId = 0,
  }) async {
    var payload = invoiceId != 0
        ? {
            "api_name": "uploadProdInvoice",
            "user_id": userController.user.value.userId.toString(),
            "sku_code": skuCode.toString(),
            "category": "invoice",
            "invoice_id": invoiceId.toString(),
            "ean_code": eanCode,
          }
        : {
            "api_name": "uploadProdInvoice",
            "user_id": userController.user.value.userId.toString(),
            "sku_code": skuCode.toString(),
            "category": "invoice",
            "ean_code": eanCode,
          };
    log(payload.toString());
    update();
    try {
      LoadingHelper.showLoading();

      final response = await ApiServices.uploadImage(
        apiUrl: '/api/v1/upload/uploadProdInvoice',
        path: file!,
        payload: payload,
      );
      if (response != null) {
        LoadingHelper.hideLoading();

        print(response.toString());
        getMyProducts();
        update(["valuenotempty"]);
        update();
        return true;
      }
    } catch (e) {}
  }

  Future getProductVideos({required String ean_code}) async {
    var payload = {
      "api_name": "getProductVideos",
      "EAN_code":
          //  ean_code == "" ? "8906084412178" :
          ean_code,
    };
    log("getProductVideos+payload" + payload.toString());
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: '/api/v1/circle/getProductVideos',
        params: payload,
      );
      if (response != null) {
        log("getMyProducts_res" + response.toString());
        final jsonMap = json.decode(response);

        productVideos = List<ProductVideos>.from(
          jsonMap["data"].map(
            (x) => ProductVideos.fromJson(x),
          ),
        );

        for (var product in jsonMap['data']) {
          if (product['video_type'] == 'FAQ') {
            containsFAQ = true;
          } else if (product['video_type'] == 'Demo') {
            containsDemo = true;
          } else if (product['video_type'] == 'Promo') {
            containsPromo = true;
          }
        }

        update();
      }
    } catch (e) {}
  }
}
