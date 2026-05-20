import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/screens/onboarding/obScreens/obScreen1.dart';
import 'package:smart_workers/screens/onboarding/obScreens/obScreen2.dart';
import 'package:smart_workers/screens/onboarding/obScreens/obScreen3.dart';
import 'package:smart_workers/screens/role_select/role_select.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  PageController _controller = PageController();

  bool onLastPage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                onLastPage = (index == 2);
              });
            },
            children: [ObScreen1(), ObScreen2(), ObScreen3()],
          ),

          Container(
            alignment: Alignment(0, 0.8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    _controller.jumpToPage(2);
                  },
                  child: CustomText(
                    "skip",
                    color: AppColors.darkBrown,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                SmoothPageIndicator(
                  controller: _controller,
                  count: 3,
                  effect: WormEffect(activeDotColor: AppColors.yellow),
                ),

                onLastPage
                    ? GestureDetector(
                        onTap: () {
                          Navigate.navigateTo(context, RoleSelect());
                        },
                        child: CustomText(
                          "done",
                          color: AppColors.darkBrown,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      )
                    : GestureDetector(
                        onTap: () {
                          _controller.nextPage(
                            duration: Duration(milliseconds: 500),
                            curve: Curves.easeIn,
                          );
                        },
                        child: CustomText(
                          "next",
                          color: AppColors.darkBrown,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
