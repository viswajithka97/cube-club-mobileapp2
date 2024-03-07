import 'dart:async';

Future<Null> buttonOntapDelayMethod(
        {required FutureOr<Null> Function() ontap}) =>
    Future.delayed(const Duration(milliseconds: 300), ontap);
