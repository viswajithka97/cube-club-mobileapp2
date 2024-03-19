import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/home_page/controller/home_controller.dart';
import 'package:Dopamine.fit/test_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../core/constants.dart';
import 'club_post_view.dart';
import 'experts_post_view.dart';
import 'leaderboard_page.dart';
import 'widgets/sliver_custom_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  final homeController = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    homeController.getExpertFeed();
    homeController.getClubFeed();
    homeController.fetchReportData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor1,
      appBar: AppBar(
        backgroundColor: kwhite,
        toolbarHeight: 0,
      ),
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                elevation: 0,
                systemOverlayStyle: SystemUiOverlayStyle.dark,
                toolbarHeight: 80,
                backgroundColor: kwhite,
                pinned: false,
                centerTitle: false,
                title: Row(
                  children: [
                    SvgPicture.asset(
                      AssetImages.cubeLogoSvg,
                      height: 30,
                      width: 30,
                    ),
                    kwidth4,
                    const Text(
                      "Cube Club",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                        color: kblack,
                        letterSpacing: -0.4,
                        fontFamily: "poppins",
                      ),
                    )
                  ],
                ),
                actions: [
                  GestureDetector(
                    onTap: () {
                      // Get.to(
                      //   () => CubeBotPage(),
                      //   transition: Transition.cupertino,
                      // );
                      Get.to(
                        () => MyHomePage(),
                        transition: Transition.cupertino,
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 16),
                      child: Image.asset(
                        AssetImages.ai_assistant,
                        height: 38,
                        width: 38,
                      ),
                    ),
                  ),
                ],
              ),
              SliverPersistentHeader(
                delegate: SliverAppBarDelegate(
                  TabBar(
                    overlayColor: const MaterialStatePropertyAll(transparent),
                    enableFeedback: false,
                    controller: _tabController,
                    indicator: const CustomTabIndicator(),
                    labelColor: primaryBGBlack,
                    indicatorColor: kblack,
                    unselectedLabelColor: primaryBGCharcoal,
                    indicatorWeight: 3,
                    unselectedLabelStyle: const TextStyle(
                      color: Color(0xFF6F7379),
                      fontSize: 12,
                      fontFamily: 'poppins',
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.14,
                    ),
                    labelStyle: const TextStyle(
                      color: Color(0xFF222831),
                      fontSize: 14,
                      fontFamily: 'poppins',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.14,
                    ),
                    tabs: const [
                      Tab(text: "Experts"),
                      Tab(text: 'Club'),
                      Tab(text: 'LeaderBoard'),
                    ],
                  ),
                  height: 50.0,
                ),
                pinned: true,
              ),
            ];
          },
          body: TabBarView(
            controller: _tabController,
            children: [
              ExpertPostPage(),
              ClubPostView(),
              LeaderBoardPage(),
            ],
          ),
        ),
      ),
    );
  }
}
