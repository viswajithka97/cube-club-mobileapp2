import 'package:flutter/material.dart';

class ConnectSDK extends StatefulWidget {
  const ConnectSDK({super.key});

  @override
  State<ConnectSDK> createState() => _ConnectSDKState();
}

class _ConnectSDKState extends State<ConnectSDK> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text("Connect SDK Page"),
      ),
    );
  }
}
