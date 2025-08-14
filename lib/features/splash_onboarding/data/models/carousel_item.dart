import 'package:october_6/core/resources/assets.dart';

class CarouselItem {
  final String title;
  final String description;
  final String backgroundImage;
  final String image;

  CarouselItem({
    required this.title,
    required this.description,
    required this.backgroundImage,
    required this.image,
  });
}

final List<CarouselItem> carouselItems = [
  CarouselItem(
    title: 'الالتحاق بمراكز 6 اكتوبر',
    description: 'تعلم بإيدك في بيئة تدريبية واقعية ومحترفة عن طريق تدريب عملي مباشر في قاعات مراكزأكتوبر.',
    backgroundImage: AppImages.onBoarding1,
    image: AppImages.trophy,
  ),
  CarouselItem(
    title: 'كورسات اوفلاين بالمقر',
    description: 'تعلم بإيدك في بيئة تدريبية واقعية ومحترفة عن طريق تدريب عملي مباشر في قاعات مراكزأكتوبر.',
    backgroundImage: AppImages.onBoarding2,
    image: AppImages.book,
  ),
  CarouselItem(
    title: 'كورسات اونلاين',
    description: 'مهاراتك تتطور بخطوة… من بيتك.\nالتدريب عن بعد...مرونة في التعلم و جودة في المحتوي.',
    backgroundImage: AppImages.onBoarding3,
    image: AppImages.onlineStudy,
  ),
  CarouselItem(
    title: 'الخريجين',
    description: 'خريجونا… فخرنا وأفضل دليل على جودة التدريب.\nمعا نحو مستقبل مهني مشرق.',
    backgroundImage: AppImages.onBoarding4,
    image: AppImages.scroll,
  )
];
