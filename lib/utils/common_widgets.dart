import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:animations/animations.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:rive/rive.dart' as rv;

import '../core/constants.dart';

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
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    letterSpacing: -0.4,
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
          SvgPicture.asset(AssetImages.ic_warning),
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

class CommmonFormFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String title, hint;
  final bool isRequired, isEnabled, isTextBlack;
  final Function(String)? onChanged;

  const CommmonFormFieldWidget({
    super.key,
    required this.controller,
    required this.title,
    this.isRequired = false,
    required this.hint,
    this.onChanged,
    this.isEnabled = true,
    this.isTextBlack = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (text) {
        if (isRequired == true) {
          if (text == null || text.isEmpty) {
            return 'Required field';
          } else {
            return null;
          }
        }
        return null;
      },
      onChanged: onChanged,
      enabled: isEnabled,
      style: isTextBlack
          ? TextStyle(
              color: kblack,
              fontWeight: FontWeight.w600,
              fontSize: 14,
              fontFamily: "poppins",
            )
          : null,
      cursorColor: const Color(0x7F223D51),
      decoration: InputDecoration(
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          borderSide: BorderSide(
            color: Color(0xffCDD2D6),
          ),
        ),
        labelText: "  $title  ",
        hintText: hint,
        hintStyle: TextStyle(
          color: const Color(0x07233E51).withOpacity(0.2),
          fontWeight: FontWeight.w600,
          fontSize: 14,
          fontFamily: "poppins",
        ),
        labelStyle: const TextStyle(
          color: Color(0x7F223D51),
          fontWeight: FontWeight.w600,
          fontFamily: "poppins",
          fontSize: 14,
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          borderSide: BorderSide(
            color: Color(0xffCDD2D6),
          ),
        ),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          borderSide: BorderSide(
            color: Color(0xffCDD2D6),
          ),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
    );
  }
}

class CommonDropDownWidget extends StatelessWidget {
  final String hint, title;
  final bool isRequired;
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final Function(String?)? onChanged;
  const CommonDropDownWidget({
    super.key,
    required this.hint,
    required this.title,
    this.isRequired = false,
    required this.items,
    this.onChanged,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField2<String>(
      buttonStyleData: const ButtonStyleData(width: 0),
      hint: Text(
        hint,
        style: TextStyle(
          color: const Color(0xff233E51).withOpacity(0.2),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      decoration: InputDecoration(
        labelText: '  $title  ',
        labelStyle: const TextStyle(
          color: Color(0x7F223D51),
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        disabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          borderSide: BorderSide(
            color: Color(0xffCDD2D6),
          ),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          borderSide: BorderSide(
            color: Color(0xffCDD2D6),
          ),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0xffCDD2D6),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
          borderSide: BorderSide(
            color: Color(0xffCDD2D6),
          ),
        ),
      ),
      value: value,
      items: items,
      validator: (text) {
        if (isRequired) {
          if (text == null || text.isEmpty) {
            return 'Required field';
          } else {
            return null;
          }
        }
        return null;
      },
      onChanged: onChanged,
      dropdownStyleData: DropdownStyleData(
        maxHeight: Get.height / 2,
        elevation: 0,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: kwhite,
          border: Border.all(
            color: Color(0xffCDD2D6),
          ),
        ),
      ),
      menuItemStyleData: const MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 16),
      ),
      autovalidateMode: AutovalidateMode.onUserInteraction,
    );
  }
}

class NewDatePicker extends StatefulWidget {
  final ValueSetter onSaved;
  final String title;
  final String initialValue;
  final bool isDateOnly;
  final bool isEndDateRequired;
  final bool isCurrentDate;

  const NewDatePicker({
    super.key,
    required this.onSaved,
    required this.title,
    this.initialValue = '',
    this.isDateOnly = false,
    this.isEndDateRequired = true,
    this.isCurrentDate = false,
  });

  @override
  State<NewDatePicker> createState() => _NewDatePickerState();
}

class _NewDatePickerState extends State<NewDatePicker> {
  DateTime currentDate = DateTime.now();
  DateTime selectedDateCurrent = DateTime.now();
  DateTime selectedDateDOB =
      DateTime.now().subtract(const Duration(days: 365 * 15));
  DateTime currentDateDOB =
      DateTime.now().subtract(const Duration(days: 365 * 15));

  @override
  void initState() {
    setState(() {
      if (widget.isCurrentDate) {
        currentDateDOB = DateTime.now();
      }
      selectedDateCurrent = DateFormat('MM/dd/yyyy').parse(
          widget.initialValue == ''
              ? DateFormat('MM/dd/yyyy').format(DateTime.now())
              : widget.initialValue);
      selectedDateDOB = DateFormat('MM/dd/yyyy').parse(widget.initialValue == ''
          ? DateFormat('MM/dd/yyyy').format(DateTime.now())
          : widget.initialValue);
    });
    super.initState();
  }

  Future<void> _selectDateDOB(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: currentDateDOB,
      firstDate: DateTime(1930),
      lastDate: widget.isEndDateRequired == false
          ? DateTime(DateTime.now().year + 1)
          : currentDateDOB,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            cardColor: kblack,
            dialogTheme: const DialogTheme(backgroundColor: kwhite),
            textTheme: const TextTheme(
              displayLarge: TextStyle(fontSize: 12.0, color: kblack),
              bodyLarge: TextStyle(fontSize: 12.0, color: kblack),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: kblack, // button text color
              ),
            ),
            datePickerTheme: const DatePickerThemeData(
              yearStyle: TextStyle(
                color: Colors.black, // This changes the color of the year
                fontWeight: FontWeight.bold,
              ),
              // Other styling options
            ),
            colorScheme: const ColorScheme.dark(
              surfaceTint: kblack,
              primary: primaryColor, // <-- Adjust primary color
              onPrimary: kwhite, // <-- Adjust text color on primary background
              onSurface: kblack,
              surface: kwhite,
              onSecondary: kblack,
              onTertiary: kblack,
              secondary: kblack,
              tertiary: kblack,
            ),
          ),
          child: child!,
        );
      },
    );
    if (pickedDate != null && pickedDate != currentDate) {
      setState(() {
        selectedDateCurrent = pickedDate;
      });
      return widget.onSaved(
        DateFormat("MM/dd/yyyy").format(pickedDate),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: Stack(
        children: [
          Container(
            // margin: const EdgeInsets.only(top: 8),
            height: 62,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: kwhite,
              borderRadius: const BorderRadius.all(
                Radius.circular(12),
              ),
              border: Border.all(
                color: const Color(0xffCDD2D6),
              ),
              // border: Border.all(
              //   color: primaryBGG,
              // ),
            ),
            child: Center(
              child: SizedBox(
                child: InkWell(
                  radius: 5,
                  onTap: () => _selectDateDOB(context),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: selectedDateCurrent == DateTime.now() &&
                                widget.initialValue == ""
                            ? Text(
                                "Select Date",
                                style: TextStyle(
                                  color:
                                      const Color(0xff233E51).withOpacity(0.2),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            : Text(
                                DateFormat("dd/MM/yyyy").format(
                                  selectedDateCurrent,
                                ),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  fontFamily: "poppins",
                                ),
                              ),
                      ),
                      const Icon(
                        Icons.arrow_drop_down_sharp,
                        color: Color(0xff919EA8),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: -4,
            left: 6,
            child: Container(
              color: kwhite,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                "DOB",
                style: TextStyle(
                  color: const Color(0xff233E51).withOpacity(0.5),
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class NewInputBoxWdiget extends StatefulWidget {
  const NewInputBoxWdiget({
    super.key,
    required this.title,
    this.hint = '',
    this.type = InputType.text,
    required this.onSaved,
    this.bgColor = kwhite,
    this.maxLine = 1,
    this.isBorderd = false,
    this.isDisabled = false,
    this.initialValue = '',
    this.onChanged,
    this.prefixIcon = const SizedBox(),
    this.isDOBDate = false,
    this.maxLength = 200,
    this.controller,
    this.minLength = 3,
    this.isRequired = true,
    this.isTitleEnabled = false,
  });

  final ValueSetter onSaved;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final String title, hint;
  final InputType type;
  final Color bgColor;
  final int maxLine;
  final bool isBorderd;
  final bool isDisabled, isDOBDate, isRequired, isTitleEnabled;
  final String initialValue;
  final Widget prefixIcon;
  final int maxLength;
  final int minLength;

  @override
  State<NewInputBoxWdiget> createState() => _NewInputBoxWdigetState();
}

class _NewInputBoxWdigetState extends State<NewInputBoxWdiget> {
  // create current date should be before 15 year from now
  // final _date = DateTime.now().subtract(Duration(days: 365 * 15));

  DateTime currentDate = DateTime.now();
  DateTime selectedDateCurrent = DateTime.now();
  DateTime currentDateDOB =
      DateTime.now().subtract(const Duration(days: 365 * 15));
  DateTime selectedDateDOB =
      DateTime.now().subtract(const Duration(days: 365 * 15));
  TimeOfDay selectedTime = TimeOfDay.now();
  String returnTime = '';

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 0), () {
      if (widget.type == InputType.time) {
        if (widget.initialValue != '') {
          if (widget.initialValue.substring(3, 5) == "00") {
            setState(() {
              selectedTime = TimeOfDay(
                  hour: int.parse(widget.initialValue.split(":")[0]),
                  minute: 0);
            });
          } else {
            setState(() {
              selectedTime = TimeOfDay(
                  hour: int.parse(widget.initialValue.split(":")[0]),
                  minute: int.parse(widget.initialValue.split(":")[1]));
            });
          }
        }
      }
      if (widget.type == InputType.date) {
        setState(() {
          selectedDateCurrent = DateFormat('MM/dd/yyyy').parse(
              widget.initialValue == ''
                  ? DateFormat('MM/dd/yyyy').format(DateTime.now())
                  : widget.initialValue);
          selectedDateDOB = DateFormat('MM/dd/yyyy').parse(
              widget.initialValue == ''
                  ? DateFormat('MM/dd/yyyy').format(DateTime.now())
                  : widget.initialValue);
        });
      }
    });
    super.initState();
  }

  Future<void> _selectDateDOB(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: currentDateDOB,
        firstDate: DateTime(1950),
        lastDate: currentDateDOB,
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: primaryColor,
                onPrimary: kwhite,
                onSurface: kblack,
              ),
              textTheme: const TextTheme(
                displayLarge: TextStyle(fontSize: 15.0),
                bodyLarge: TextStyle(fontSize: 15.0),
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: kblack,
                ),
              ),
            ),
            child: child!,
          );
        });

    if (pickedDate != null && pickedDate != currentDateDOB) {
      // set state here
      setState(() {
        selectedDateDOB = pickedDate;
      });
      return widget.onSaved(
        DateFormat.yMd().format(pickedDate),
      );
    }
  }

  Future<void> _selectDateCurrent(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: selectedDateCurrent,
        firstDate: DateTime(1950),
        lastDate: DateTime(3055),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: primaryColor, // <-- SEE HERE
                onPrimary: kwhite, // <-- SEE HERE
                onSurface: kblack, // <-- SEE HERE
              ),
              textTheme: const TextTheme(
                displayLarge: TextStyle(fontSize: 15.0),
                bodyLarge: TextStyle(fontSize: 15.0),
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: kblack, // button text color
                ),
              ),
            ),
            child: child!,
          );
        });

    if (pickedDate != null && pickedDate != currentDate) {
      // set state here
      setState(() {
        selectedDateCurrent = pickedDate;
      });
      return widget.onSaved(
        DateFormat.yMd().format(pickedDate),
      );
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    String finalHour;
    String finalMinute;
    final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        helpText: "Select your schedule".toUpperCase(),
        initialTime: selectedTime,
        // initialEntryMode: TimePickerEntryMode.input,
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: primaryColor, // <-- SEE HERE
                onPrimary: kblack, // <-- SEE HERE
                onSurface: primaryColor, // <-- SEE HERE
              ),
              textTheme: const TextTheme(
                  // headline1: TextStyle(fontSize: 12.0),
                  // bodyText1: TextStyle(fontSize: 12.0),
                  ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red, // button text color
                ),
              ),
            ),
            child: child!,
          );
        });
    if (pickedTime != null) {
      setState(() {
        selectedTime = pickedTime;
      });
      if (pickedTime.hour.toString().characters.length == 1) {
        finalHour = '0${pickedTime.hour}';
      } else {
        finalHour = pickedTime.hour.toString();
      }

      if (pickedTime.minute.toString().characters.length == 1) {
        finalMinute = '0${pickedTime.minute}';
      } else {
        finalMinute = pickedTime.minute.toString();
      }
      returnTime = finalHour + ":" + finalMinute + ':00';
    }
    return widget.onSaved(returnTime);
  }

  String formatTimeOfDay(TimeOfDay tod) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, tod.hour, tod.minute);
    final format = DateFormat.jm(); //"6:00 AM"
    return format.format(dt);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
          visible: widget.isTitleEnabled,
          child: Column(
            children: [
              widget.title.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: Text(
                        widget.title,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: kblack.withOpacity(0.2),
                        ),
                      ),
                    )
                  : const SizedBox(),
              kheight4
            ],
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
              color: widget.bgColor,
              borderRadius: BorderRadius.circular(defaultBorderRadius),
              border: Border.all(
                color:
                    widget.isBorderd == false ? Colors.transparent : primaryBGG,
              )),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                showInputUI(context, widget.type),
              ],
            ),
          ),
        ),
      ],
    );
  }

  bool isValidEmail(String email) {
    return RegExp(
            r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(email);
  }

  showInputUI(BuildContext context, InputType type) {
    switch (type) {
      case InputType.text:
        return TextFormField(
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.only(left: 8, top: 5),
            counter: const SizedBox(),
            border: InputBorder.none,
            hintText: widget.hint.toString(),
            hintStyle: GoogleFonts.outfit(
              textStyle: const TextStyle(
                color: Color(0xffBDBFC1),
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          scrollPadding: const EdgeInsets.only(
            bottom: 40,
          ),

          initialValue: widget.initialValue == "" ? null : widget.initialValue,
          onChanged: widget.onChanged,
          enabled: !widget.isDisabled,
          onSaved: widget.onSaved,
          controller: widget.controller,
          // padding: const EdgeInsets.symmetric(vertical: 0),

          maxLines: widget.maxLine,
          maxLength: widget.maxLength,
          // decoration: BoxDecoration(
          //   color: widget.bgColor,
          // ),
          // prefix: widget.prefixIcon,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (text) {
            // apply isRequired
            if (widget.isRequired == true) {
              if (text == null || text.isEmpty) {
                return 'Required field';
              }
              if (text.length < widget.minLength) {
                return 'Too short';
              }
            }
            return null;
          },
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: kblack,
          ),
        );

      case InputType.email:
        return TextFormField(
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.only(left: 8, top: 5),
            counter: const SizedBox(),
            border: InputBorder.none,
            hintText: widget.hint.toString(),
            hintStyle: GoogleFonts.poppins(
              textStyle: const TextStyle(
                color: Color(0xffBDBFC1),
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          scrollPadding: const EdgeInsets.only(
            bottom: 40,
          ),

          initialValue: widget.initialValue == "" ? null : widget.initialValue,
          onChanged: widget.onChanged,
          enabled: !widget.isDisabled,
          onSaved: widget.onSaved,
          controller: widget.controller,
          // padding: const EdgeInsets.symmetric(vertical: 0),

          maxLines: widget.maxLine,
          maxLength: widget.maxLength,
          // decoration: BoxDecoration(
          //   color: widget.bgColor,
          // ),
          // prefix: widget.prefixIcon,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (input) => isValidEmail(input!) ? null : 'Invalid Email',
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.w500, color: kblack),
        );

      case InputType.number:
        return SizedBox(
          child: CupertinoTextFormFieldRow(
            readOnly: widget.isDisabled,
            initialValue:
                widget.initialValue == "" ? null : widget.initialValue,
            // enabled: ,
            onSaved: widget.onSaved,
            controller: widget.controller,
            placeholder: widget.hint.toString(),
            padding: const EdgeInsets.only(left: 4, top: 5, bottom: 5),
            placeholderStyle: const TextStyle(color: Colors.grey, fontSize: 15),
            maxLines: widget.maxLine,
            maxLength: widget.maxLength,
            decoration: BoxDecoration(
              color: widget.bgColor,
            ),
            onChanged: widget.onChanged,
            keyboardType: TextInputType.phone,
            style: Theme.of(context).textTheme.displayMedium,
            validator: (text) {
              if (widget.isRequired == true) {
                if (text == null || text.isEmpty) {
                  return 'Required field';
                }
                if (text.length < widget.minLength) {
                  return 'Too short';
                }
              }
              return null;
            },
          ),
        );

      case InputType.date:
        return SizedBox(
          height: 35,
          child: InkWell(
            radius: 5,
            onTap: () => widget.isDOBDate
                ? _selectDateDOB(context)
                : _selectDateCurrent(context),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    DateFormat.d().add_yMMM().format(
                          widget.isDOBDate
                              ? selectedDateDOB
                              : selectedDateCurrent,
                        ),
                    style: const TextStyle(fontSize: 18, color: primaryColor),
                  ),
                ),
                SizedBox(
                    height: 24,
                    width: 24,
                    child: SvgPicture.asset('images/calendar-tick.svg')),
              ],
            ),
          ),
        );

      case InputType.time:
        return SizedBox(
          height: 35,
          child: GestureDetector(
            onTap: () => _selectTime(context),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  selectedTime.format(context),
                  style: const TextStyle(fontSize: 18),
                ),
                const Icon(
                  Icons.access_time_outlined,
                  color: primaryBGCharcoal,
                )
              ],
            ),
          ),
        );

      default:
        return SizedBox(
          child: CupertinoTextFormFieldRow(
            initialValue:
                widget.initialValue == "" ? null : widget.initialValue,
            decoration: const BoxDecoration(
              color: kwhite,
            ),
            enabled: !widget.isDisabled,
            onSaved: widget.onSaved,
            controller: widget.controller,
            placeholder: widget.hint.toString(),
            padding: const EdgeInsets.all(0),
            maxLines: widget.maxLine,
            maxLength: widget.maxLength,
            placeholderStyle: const TextStyle(color: Colors.grey, fontSize: 15),
            onChanged: widget.onChanged,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        );
    }
  }
}

enum InputType {
  text,
  number,
  email,
  password,
  date,
  time,
}

class LoadingHelper {
  static void showLoading(
      [String title = '',
      String description = '',
      String isTextEnabled = "",
      bool isRive = false]) {
    Get.isSnackbarOpen ? Get.closeAllSnackbars() : null;
    Future.delayed(const Duration(milliseconds: 0)).then((_) {
      Get.dialog(
        Dialog(
          elevation: 0,
          backgroundColor: kwhite,
          alignment: Alignment.center,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: OpenContainer(
              closedElevation: 20,
              tappable: false,
              closedColor: Colors.transparent,
              closedBuilder: (context, _) {
                return Container(
                  height: 200, //210
                  width: 100,
                  decoration: BoxDecoration(
                    color: kwhite,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: isRive
                      ? Center(
                          child: SizedBox(
                            height: 200,
                            width: 200,
                            child: rv.RiveAnimation.asset(
                              RiveAssets.loading_rive,
                            ),
                          ),
                        )
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            title.isNotEmpty
                                ? Text(title,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: primaryBGCharcoal,
                                    ))
                                : const SizedBox(),
                            // const SizedBox(height: 20),

                            const SizedBox(height: 20),
                            description.isNotEmpty
                                ? Text(description,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400,
                                      color: primaryBGBlack,
                                    ))
                                : const SizedBox(),
                            // const SizedBox(height: 20),
                            isTextEnabled == ""
                                ? SizedBox()
                                : Column(
                                    children: [
                                      CircularProgressIndicator.adaptive(),
                                      kheight15,
                                      Text(
                                        "Please wait while we upload your video...",
                                        style: TextStyle(
                                            fontSize: 14,
                                            color: primaryBGCharcoal),
                                        textAlign: TextAlign.center,
                                      ).paddingSymmetric(horizontal: 16),
                                    ],
                                  )
                          ],
                        ),
                );
              },
              openBuilder: (context, _) {
                return const SizedBox();
              },
            ),
          ),
        ),
        // barrierDismissible: false,
        // transitionCurve: Curves.fastOutSlowIn,
        // barrierColor: kblack.withOpacity(0.5),
      );
    });
  }

  static void hideLoading() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }
}
