import 'package:Dopamine.fit/profile_page/pages/edit_profile_page.dart';
import 'package:Dopamine.fit/profile_page/pages/settings_page.dart';
import 'package:Dopamine.fit/warranty_flow/pages/my_products_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../coins/pages/coins_details_page.dart';
import '../../controllers/user_controller.dart';
import '../../core/asset_images.dart';
import '../../core/constants.dart';
import '../../user_activity/pages/user_activity_page.a.dart';
import '../../utils/button_delay.dart';
import '../../utils/common_widgets.dart';
import 'widgets/profile_picture_widget.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final userController = Get.find<UserController>();
  String appVersion = "1.0.0 + 1";

  @override
  void initState() {
    super.initState();
    getAppVersion();
  }

  Future getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      appVersion = '${packageInfo.version}+${packageInfo.buildNumber}';
    });
    return packageInfo.version;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor1,
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 150,
        title: Obx(
          () => Stack(
            children: [
              Column(
                children: [
                  ProfilePicWidget(
                    imageUrl: userController.user.value.userProfileImage ?? "",
                    firstLetter: "",
                  ),
                  kheight10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        userController.user.value.firstName.toString(),
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                      kwidth10,
                      userController.user.value.roleId == 9
                          ? Image.asset(
                              AssetImages.verifiedIcon,
                              height: 27,
                              width: 24,
                            )
                          : SizedBox(),
                    ],
                  ),
                ],
              ),
              Align(
                alignment: Alignment.topRight,
                child: _OptionsMenu(userController: userController),
              ),
            ],
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() {
                    return _AppbarTilesWidget(
                      image: AssetImages.totalActivitesIcon,
                      count: userController.userActivityList.length.toString(),
                      title: "Activities",
                      ontap: () {
                        buttonOntapDelayMethod(ontap: () {
                          Get.to(() => UserActivityPage(),
                              transition: Transition.cupertino);
                        });
                      },
                    );
                  }),
                  const Gap(24),
                  _AppbarTilesWidget(
                    image: AssetImages.coinsIcon,
                    count: userController.user.value.totalCoins.toString(),
                    title: "Cube Coins",
                    ontap: () {
                      buttonOntapDelayMethod(ontap: () {
                        Get.to(
                          () => CoinsDetailPage(),
                          transition: Transition.cupertino,
                        );
                      });
                    },
                  ),
                ],
              ),
              kheight22,
            ],
          ),
        ),
        actions: [],
      ),
      body: Center(
        child: Container(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  AnimationConfiguration.staggeredList(
                    position: 0,
                    child: SlideAnimation(
                      verticalOffset: 50.0,
                      child: FadeInAnimation(
                        child: _TileWidget(
                          title: "My Products",
                          subtitle: "Warranty and more",
                          image: WarrantyAssets.my_products_icon,
                          ontap: () {
                            buttonOntapDelayMethod(ontap: () {
                              Get.to(
                                () => MyProductsPage(),
                                transition: Transition.cupertino,
                              );
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                  kheight16,
                  AnimationConfiguration.staggeredList(
                    position: 0,
                    child: SlideAnimation(
                      verticalOffset: 50.0,
                      child: FadeInAnimation(
                        child: _TileWidget(
                          title: "My Activities",
                          subtitle: "Your workout logs and progress",
                          image: ActivityAssets.my_activities_icon,
                          ontap: () {
                            buttonOntapDelayMethod(ontap: () {
                              Get.to(() => UserActivityPage(),
                                  transition: Transition.cupertino);
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                  const Gap(24),
                  Text(
                    "Version $appVersion",
                    style: TextStyle(
                      color: kblack.withOpacity(0.5),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFamily: poppinsFont,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionsMenu extends StatelessWidget {
  const _OptionsMenu({
    required this.userController,
  });

  final UserController userController;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(12),
        bottomLeft: Radius.circular(12),
        bottomRight: Radius.circular(12),
      )),
      icon: const Icon(Icons.more_vert, color: kblack),
      onSelected: (item) {
        if (item == 0) {
          Get.to(() => EditProfilePage(), transition: Transition.cupertino);
        } else if (item == 1) {
          Get.to(() => SettingsPage(), transition: Transition.cupertino);
        } else if (item == 2) {
          userController.logOutFun();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem<int>(
          value: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Edit Profile',
                style: TextStyle(
                  color: kblack,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.32,
                ),
              ),
              kwidth5,
            ],
          ),
        ),
        PopupMenuItem<int>(
          value: 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Settings',
                style: TextStyle(
                  color: kblack,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.32,
                ),
              ),
              kwidth5,
            ],
          ),
        ),
        PopupMenuItem<int>(
          value: 2,
          child: Text(
            "Log out",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.2,
              color: Color(0xffFC3939),
            ),
          ),
        ),
      ],
    );
  }
}

class _TileWidget extends StatelessWidget {
  const _TileWidget({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.ontap,
  });

  final String title, subtitle, image;
  final VoidCallback ontap;

  @override
  Widget build(BuildContext context) {
    return KContainer(
      ontap: ontap,
      width: Get.width,
      padding: const EdgeInsets.only(
        left: 14,
      ),
      borderRadius: kradius16,
      color: kwhite,
      child: Stack(
        // mainAxisSize: MainAxisSize.min,
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              bottom: 23,
              top: 23,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    fontFamily: poppinsFont,
                    letterSpacing: -0.4,
                  ),
                ),
                kheight4,
                Text(
                  subtitle,
                  style: TextStyle(
                    fontFamily: poppinsFont,
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    letterSpacing: -0.4,
                    color: const Color(0xff0B0B0B).withOpacity(0.5),
                  ),
                )
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Image.asset(
              image,
              height: 91,
            ),
          )
        ],
      ),
    );
  }
}

class _AppbarTilesWidget extends StatelessWidget {
  const _AppbarTilesWidget({
    required this.image,
    required this.count,
    required this.ontap,
    required this.title,
  });

  final VoidCallback ontap;
  final String image, count, title;

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: ontap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 27, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: const Color(0xffF7F5F2),
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  image,
                  height: 24,
                  width: 24,
                ),
                const Gap(8),
                Text(
                  count,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                    letterSpacing: -0.4,
                  ),
                ),
              ],
            ),
            kheight8,
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
                color: Color(0xff807F7D),
                letterSpacing: -0.4,
              ),
            )
          ],
        ),
      ),
    );
  }
}
