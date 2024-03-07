import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;
  // bool isLoading = true;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            WebView(
              key: const PageStorageKey('myWebView'),
              onPageFinished: (url) {
                setState(() {
                  // isLoading = false;
                });
              },
              javascriptMode: JavascriptMode.unrestricted,
              initialUrl: "https://thecubeclub.com/collections/inapp",
            ),
            // isLoading
            //     ? const Center(
            //         child: CircularProgressIndicator.adaptive(),
            //       )
            //     : const SizedBox()
          ],
        ),
      ),
    );
  }
}
