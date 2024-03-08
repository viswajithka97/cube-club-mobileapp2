import 'package:get/get.dart';

class ActivityController extends GetxController {
  var isVideoSelected = false.obs;
  var isVideoRecording = false.obs;

  List<ProofClicked> proofsClicked = [];
}

class ProofClicked {
  final String path;
  final String type;

  ProofClicked({
    required this.path,
    required this.type,
  });
}
