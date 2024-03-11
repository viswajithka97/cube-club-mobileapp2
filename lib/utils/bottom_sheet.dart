import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class FloatingModal extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  const FloatingModal(
      {Key? key, required this.child, this.backgroundColor, this.borderRadius})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 70),
        child: Material(
          color: backgroundColor,
          clipBehavior: Clip.antiAlias,
          borderRadius: borderRadius ?? BorderRadius.circular(25),
          elevation: 10,
          child: child,
        ),
      ),
    );
  }
}

Future<T> showFloatingModalBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color? backgroundColor,
  Color? barrierColor,
  bool isDismissible = true,
  BorderRadius? borderRadius,
}) async {
  final result = await showCustomModalBottomSheet(
    context: context,
    builder: builder,
    backgroundColor: backgroundColor,
    barrierColor: barrierColor,
    elevation: 0,
    containerWidget: (_, animation, child) => FloatingModal(
      child: child,
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
    ),
    expand: false,
    isDismissible: isDismissible,
  );

  return result;
}
