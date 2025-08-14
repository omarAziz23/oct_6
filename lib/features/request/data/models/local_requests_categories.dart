import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/request/data/models/local_requests_category_model.dart';

class LocalRequestsCategories {
  // طلبات القيد
  static final List<LocalRequestCategoryModel> enrollmentRequests = [
    const LocalRequestCategoryModel(
      id: 17,
      name: 'طلب إثبات قيد',
      svg: AppSvgs.clipboardTick,
    ),
    const LocalRequestCategoryModel(
      id: 9,
      name: 'طلب إثبات قيد مع الجدول',
      svg: AppSvgs.documentCopy,
    ),
    const LocalRequestCategoryModel(
      id: 8,
      name: 'طلب إعادة قيد',
      svg: AppSvgs.clipboardExport,
    ),
  ];

  // طلبات التحويل
  static final List<LocalRequestCategoryModel> transferRequests = [
    const LocalRequestCategoryModel(
      id: 4,
      name: 'طلب تحويل دراسة مكثفة',
      svg: AppSvgs.arrangeCircle,
    ),
    const LocalRequestCategoryModel(
      id: 7,
      name: 'طلب تحويل',
      svg: AppSvgs.export,
    ),
    const LocalRequestCategoryModel(
      id: 10,
      name: 'طلب إنتساب',
      svg: AppSvgs.sendSquare,
    ),
  ];

  // طلبات ورقية
  static final List<LocalRequestCategoryModel> paperRequests = [
    const LocalRequestCategoryModel(
      id: 12,
      name: 'طلب تسليم أوراق',
      svg: AppSvgs.clipboardTick,
    ),
    const LocalRequestCategoryModel(
      id: 13,
      name: 'طلب شهادة تخرج بدل فاقد',
      svg: AppSvgs.bill,
    ),
    const LocalRequestCategoryModel(
      id: 1,
      name: 'طلب سحب أوراق',
      svg: AppSvgs.clipboardClose,
    ),
  ];

  // طلبات مالية
  static final List<LocalRequestCategoryModel> financialRequests = [
    const LocalRequestCategoryModel(
      id: 6,
      name: 'طلب جدولة مصروفات',
      svg: AppSvgs.dollarCircle,
    ),
    const LocalRequestCategoryModel(
      id: 5,
      name: 'طلب تخفيض مصروفات',
      svg: AppSvgs.discountShape,
    ),
    const LocalRequestCategoryModel(
      id: 19,
      name: 'طلب تحويل نظام السداد',
      svg: AppSvgs.dollarCircle,
    ),
  ];

  // طلبات اخرى
  static final List<LocalRequestCategoryModel> otherRequests = [
    const LocalRequestCategoryModel(
      id: 2,
      name: 'طلب تأجيل دراسة',
      svg: AppSvgs.menuBoard,
    ),
    const LocalRequestCategoryModel(
      id: 14,
      name: 'طلب تظلم',
      svg: AppSvgs.documentColored,
    ),
    const LocalRequestCategoryModel(
      id: 18,
      name: 'طلب كارنيه نقابة',
      svg: AppSvgs.bill,
    ),
    const LocalRequestCategoryModel(
      id: 20,
      name: 'الشكاوى و المقترحات',
      svg: AppSvgs.menuBoard,
    ),
  ];
}
