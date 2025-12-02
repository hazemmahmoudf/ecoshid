import 'package:ecoshid/core/constants/app_images.dart';

class OnboardModel {
  final String image;
  final String title;
  final String description;

  OnboardModel({required this.image, required this.title, required this.description});

  static List<OnboardModel> onboardData=[
    OnboardModel(image: AppImages.onBoarding_1, title: "Control Your Energy Easily", description: "Monitor your home devices and track their power usage anytime, anywhere."),
    OnboardModel(image: AppImages.onBoarding_2, title: "Real-Time Monitoring", description: "Stay updated with instant insights for every connected device."),
    OnboardModel(image: AppImages.onBoarding_3, title: "Save Power & Money", description: "Get smart reports that help you reduce electricity waste and save money."),
  ];
}