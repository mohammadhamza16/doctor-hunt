import 'package:doctor_hunt/core/constants/assets.dart';
import 'package:doctor_hunt/features/onboarding/components/onboarding_page.dart';
import 'package:doctor_hunt/features/onboarding/model/on_boarding_model.dart';
import 'package:flutter/material.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  late PageController pageController;
  @override
  void initState() {
    pageController = PageController();

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }

  final List<OnBoardingModel> onBoardingData = [
    OnBoardingModel(
      image: Assets.jpgOnboarding1,
      title: 'Find Doctors Easily',
      subTitle: 'Search and book appointments \n with top doctors near you.',
    ),
    OnBoardingModel(
      image: Assets.jpgOnboarding2,
      title: 'Health Records',
      subTitle: 'Access and manage \n your health records securely.',
    ),
    OnBoardingModel(
      image: Assets.jpgOnboarding3,
      title: 'Get Reminders',
      subTitle:
          'Receive timely reminders for \n your medications and appointments.',
    ),
  ];

  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: PageView(
          controller: pageController,
          onPageChanged: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          children: List.generate(3, (index) {
            return OnBoardingPage(
              onBoardingData: onBoardingData,
              pageController: pageController,
              currentIndex: currentIndex,
            );
          }),
        ),
      ),
    );
  }
}
