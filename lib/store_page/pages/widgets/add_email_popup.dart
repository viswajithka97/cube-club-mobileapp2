import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';
import '../../controller/coupon_controller.dart';

addEmailPopup({
  required BuildContext context,
}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AddEmailPopup();
    },
  );
}

class AddEmailPopup extends StatefulWidget {
  AddEmailPopup({
    Key? key,
  }) : super(key: key);

  @override
  State<AddEmailPopup> createState() => _AddEmailPopupState();
}

class _AddEmailPopupState extends State<AddEmailPopup> {
  final textController = TextEditingController();
  final _formKey1 = GlobalKey<FormState>();

  final couponController = Get.find<CouponController>();

  dialogContent(BuildContext context) {
    return Container(
      width: Get.width,
      padding: EdgeInsets.only(left: 16, bottom: 16, top: 0),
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
          Stack(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.close)),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              right: 16,
            ),
            child: Column(
              children: [
                kheight10,
                Text(
                  'Enter your email',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.80,
                  ),
                ),
                kheight20,
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: SizedBox(
                      width: 291,
                      child: Text(
                        'Please enter your email to get the coupon',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFFA5A5A5),
                          fontSize: 12,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          height: 0.12,
                          letterSpacing: -0.24,
                        ),
                      ),
                    )),
                kheight20,
                Container(
                  decoration: BoxDecoration(
                    borderRadius: kradius10,
                    color: Color(0xFFF0F0F0),
                  ),
                  child: Form(
                    key: _formKey1,
                    child: TextFormField(
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 8, top: 5),
                        counter: SizedBox(),
                        border: InputBorder.none,
                        hintText: "Enter Here",
                        hintStyle: TextStyle(
                          color: Color(0x190A0A0A),
                          fontSize: 18,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter an email';
                        } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                            .hasMatch(value)) {
                          return 'Please enter a valid email address';
                        }
                        return null;
                      },
                      scrollPadding: const EdgeInsets.only(
                        bottom: 40,
                      ),
                      controller: textController,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: kblack,
                      ),
                    ),
                  ),
                ),
                kheight30,
                PrimaryButton(
                  title: "Add email",
                  onTap: () {
                    if (_formKey1.currentState!.validate()) {
                      Get.back();
                      couponController.addEmail(email: textController.text);
                    }
                  },
                ),
              ],
            ),
          ),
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
