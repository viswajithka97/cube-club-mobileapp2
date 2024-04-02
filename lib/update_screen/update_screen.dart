import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_in_store_app_version_checker/flutter_in_store_app_version_checker.dart';
import 'package:open_store/open_store.dart';

import '../utils/common_widgets.dart';

class UpdateScreen extends StatelessWidget {
  final InStoreAppVersionCheckerResult value;
  UpdateScreen({
    super.key,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              kheight20,
              Text(
                'Cube Club',
                style: TextStyle(
                  color: Color(0xFF0A0A0A),
                  fontSize: 34,
                  fontStyle: FontStyle.italic,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.36,
                ),
              ),
              Text(
                'V ${value.newVersion}',
                style: TextStyle(
                  color: Color(0xFF0A0A0A),
                  fontSize: 16,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.64,
                ),
              ),
              kheight20,
              Image.asset(
                AssetImages.update_now_bg,
                height: 300,
              ),
              kheight40,
              Text(
                'We’re Better than ever',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.96,
                ),
              ),
              kheight20,
              Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    "Get ready for a thrilling upgrade! Experience the power of new workout features and challenges for an unmatched experience. Enjoy lightning-fast performance and seamless tracking. We've crushed bugs for a smoother, glitch-free Dopamine. Update now and dive into the excitement!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF777777),
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.28,
                      height: 1.5,
                    ),
                  ))
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          // vertical: 2,
        ),
        child: PrimaryButton(
            title: "Update now",
            onTap: () {
              OpenStore.instance.open(
                appStoreId: "1618767813",
                androidAppBundleId: "fit.dopamine.business",
              );
            }),
      ),
    );
  }
}
