import 'package:cubeclubapp/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.title,
    required this.onTap,
    this.isDisabled = false,
    this.isGenerated = false,
    this.isBackGroundTransparent = false,
    this.isDark = false,
  });
  final String title;
  final VoidCallback onTap;

  final bool isDisabled, isDark, isGenerated, isBackGroundTransparent;

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: onTap,
      child: IgnorePointer(
        ignoring: isDisabled,
        child: Container(
          height: 55,
          width: double.infinity,
          decoration: BoxDecoration(
            color: isBackGroundTransparent == true
                ? transparent
                : isGenerated == true
                    ? primaryBGG
                    : isDisabled
                        ? primaryBGBlack
                        : primaryColor,
            borderRadius: BorderRadius.circular(defaultBorderRadius / 1.2),
            gradient: isBackGroundTransparent == true
                ? null
                : isGenerated == true
                    ? const LinearGradient(
                        colors: [
                          primaryBGG,
                          primaryBGG,
                        ],
                      )
                    : !isDisabled
                        ? isDark
                            ? const LinearGradient(
                                colors: [
                                  primaryBGBlack,
                                  primaryBGBlack,
                                ],
                              )
                            : const LinearGradient(
                                colors: [
                                  Color(0xff222222),
                                  Color(0xff222222),
                                ],
                              )
                        : LinearGradient(
                            colors: [
                              const Color(0xff222222).withOpacity(0.7),
                              const Color(0xff222222).withOpacity(0.7),
                            ],
                          ),
            boxShadow: isBackGroundTransparent == true
                ? null
                : isDisabled
                    ? null
                    : [
                        BoxShadow(
                          color: kblack.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 5,
                          offset: const Offset(0, 4),
                        ),
                      ],
          ),
          child: Center(
            child: Text(
              title.toString(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    color: isBackGroundTransparent == true
                        ? primaryColor
                        : isGenerated == true
                            ? const Color(0xffBDBFC1)
                            : isDisabled
                                ? kwhite
                                : primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

class PrimaryButtonIntroScreen extends StatelessWidget {
  const PrimaryButtonIntroScreen({
    super.key,
    required this.onTap,
    required this.child,
    this.isDisabled = false,
    this.isDark = false,
  });

  final VoidCallback onTap;
  final bool isDisabled, isDark;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: onTap,
      child: IgnorePointer(
        ignoring: isDisabled,
        child: Container(
          height: 55,
          width: double.infinity,
          decoration: BoxDecoration(
            color: kblack,
            borderRadius: BorderRadius.circular(defaultBorderRadius / 1.2),
            gradient: !isDisabled
                ? isDark
                    ? LinearGradient(
                        colors: [
                          kblack,
                          kblack.withOpacity(0.8),
                        ],
                      )
                    : const LinearGradient(
                        colors: [
                          kblack,
                          kblack,
                        ],
                      )
                : const LinearGradient(
                    colors: [
                      Color(0xffDCDCDC),
                      Color(0xffDCDCDC),
                    ],
                  ),
            boxShadow: isDisabled
                ? null
                : [
                    BoxShadow(
                      color: kblack.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 5,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class WarningDialog extends StatelessWidget {
  const WarningDialog(
      {super.key,
      this.description,
      required this.btnTitle,
      this.onTap,
      this.isWarn = false,
      this.isOops = false});
  final String? description;
  final String? btnTitle;
  final VoidCallback? onTap;
  final bool isWarn;
  final bool isOops;

  dialogContent(BuildContext context) {
    return Container(
      width: Get.width,
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 10),
      decoration: BoxDecoration(
        color: primaryBGG,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(10),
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
          SvgPicture.asset("assets/icons/ic_warning.svg"),
          kheight10,
          Text(
            isOops == true ? "Oops!" : "Warning!",
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 19.0,
              color: primaryBGBlack,
              fontWeight: FontWeight.w500,
            ),
          ),
          kheight10,
          Text(
            description.toString(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 17.0,
              color: primaryBGCharcoal,
              fontWeight: FontWeight.w200,
            ),
          ),
          kheight20,
          PrimaryButton(
            title: "Okay",
            onTap: onTap!,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: dialogContent(context),
    );
  }
}

class KContainer extends StatelessWidget {
  final Widget? child;
  final EdgeInsetsGeometry? padding, margin;
  final double? height, width;
  final List<Color>? gradient;
  final Border? border;
  final bool? isgradient;
  final BorderRadiusGeometry? borderRadius;
  final Color? color;
  final String? decorationImageUrl;
  final VoidCallback? ontap;
  final List<BoxShadow>? boxShadow;
  final BoxShape shape;
  const KContainer({
    super.key,
    this.child,
    this.padding,
    this.margin,
    this.height,
    this.width,
    this.borderRadius,
    this.color,
    this.border,
    this.gradient,
    this.isgradient = false,
    this.decorationImageUrl,
    this.boxShadow,
    this.ontap,
    this.shape = BoxShape.rectangle,
  });

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: ontap,
      child: Container(
        padding: padding,
        margin: margin,
        height: height,
        width: width ?? Get.width,
        decoration: BoxDecoration(
            shape: shape,
            borderRadius: borderRadius,
            border: border,
            color: isgradient == true ? null : color,
            gradient:
                isgradient == true ? LinearGradient(colors: gradient!) : null,
            image: decorationImageUrl == null
                ? null
                : DecorationImage(
                    image: AssetImage(
                      decorationImageUrl.toString(),
                    ),
                    fit: BoxFit.cover),
            boxShadow: boxShadow),
        child: child,
      ),
    );
  }
}
