import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:october_6/core/helpers/cubit/academy_contact/academy_contact_cubit.dart';
import 'package:october_6/core/helpers/cubit/app_cubit.dart';
import 'package:october_6/core/models/app_repo/app_repo.dart';
import 'package:october_6/core/models/app_repo/app_repo_impl.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/core/networking/dio_factory.dart';
import 'package:october_6/features/about/data/repo/about_repo.dart';
import 'package:october_6/features/about/data/repo/about_repo_impl.dart';
import 'package:october_6/features/about/presentation/manager/about_academy/about_academy_cubit.dart';
import 'package:october_6/features/about/presentation/manager/academy_branch/academy_branch_cubit.dart';
import 'package:october_6/features/about/presentation/manager/parteners/partners_cubit.dart';
import 'package:october_6/features/academy_images/data/repo/academy_images_repo.dart';
import 'package:october_6/features/academy_images/data/repo/academy_images_repo_impl.dart';
import 'package:october_6/features/academy_images/presentation/manager/academy_images_cubit/academy_images_cubit.dart';
import 'package:october_6/features/category_terms/data/repo/category_term_repo.dart';
import 'package:october_6/features/category_terms/data/repo/category_term_repo_impl.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/manager/check_enrollment_cubit/check_enrollment_cubit.dart';
import 'package:october_6/features/category_terms/presentation/manager/courses_layout_cubit/layout_cubit.dart';
import 'package:october_6/features/chat/data/repo/chat_repo.dart';
import 'package:october_6/features/chat/data/repo/chat_repo_impl.dart';
import 'package:october_6/features/chat/presentation/manager/chat_cubit/chat_cubit.dart';
import 'package:october_6/features/courses/data/repo/courses_repo.dart';
import 'package:october_6/features/courses/data/repo/courses_repo_impl.dart';
import 'package:october_6/features/courses/presentation/manager/courses/courses_cubit.dart';
import 'package:october_6/features/courses/presentation/manager/user_category/user_category_cubit.dart';
import 'package:october_6/features/home/data/repos/home_repo.dart';
import 'package:october_6/features/home/data/repos/home_repo_impl.dart';
import 'package:october_6/features/home/presentation/manager/academy_videos/academy_videos_cubit.dart';
import 'package:october_6/features/home/presentation/manager/categories/categories_cubit.dart';
import 'package:october_6/features/home/presentation/manager/count_statistics/count_statistics_cubit.dart';
import 'package:october_6/features/home/presentation/manager/home/home_cubit.dart';
import 'package:october_6/features/home/presentation/manager/reviews/reviews_cubit.dart';
import 'package:october_6/features/login/data/repo/auth_repo.dart';
import 'package:october_6/features/login/data/repo/auth_repo_impl.dart';
import 'package:october_6/features/login/presentation/manager/auth_cubit.dart';
import 'package:october_6/features/my_courses/data/repo/my_courses_repo.dart';
import 'package:october_6/features/my_courses/data/repo/my_courses_repo_impl.dart';
import 'package:october_6/features/my_courses/presentation/manager/my_courses_layout/my_courses_layout_cubit.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/profile/data/repo/profile_repo.dart';
import 'package:october_6/features/profile/data/repo/profile_repo_impl.dart';
import 'package:october_6/features/profile/presentation/manager/exam_schedule_cubit/exam_schedule_cubit.dart';
import 'package:october_6/features/profile/presentation/manager/lecture_schedule/lecture_schedule_cubit.dart';
import 'package:october_6/features/profile/presentation/manager/notifications_cubit/notifications_cubit.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:october_6/features/quiz/data/repo/quiz_repo.dart';
import 'package:october_6/features/quiz/data/repo/quiz_repo_impl.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/request/data/repo/requests_repo.dart';
import 'package:october_6/features/request/data/repo/requests_repo_impl.dart';
import 'package:october_6/features/request/presentation/manager/download_cubit/download_cubit.dart';
import 'package:october_6/features/request/presentation/manager/previous_requests_cubit/previous_requests_cubit.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';
import 'package:october_6/features/store/data/repo/store_repo_impl.dart';
import 'package:october_6/features/store/presentation/manager/best_offers_cubit/best_offers_cubit.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/manager/filter_layout_cubit/filter_layout_cubit.dart';
import 'package:october_6/features/store/presentation/manager/filter_result_cubit/filter_result_cubit.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/manager/offers_cubit/offers_cubit.dart';
import 'package:october_6/features/store/presentation/manager/recent_courses_cubit/recent_courses_cubit.dart';
import 'package:october_6/features/store/presentation/manager/school_supplies_cubit/school_supplies_cubit.dart';
import 'package:october_6/features/store/presentation/manager/store_categories_cubit/store_categories_cubit.dart';
import 'package:october_6/features/store/presentation/manager/store_product_cubit/store_product_cubit.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_model.dart';
import 'package:october_6/features/study_hall/data/repo/study_hall_repo.dart';
import 'package:october_6/features/study_hall/data/repo/study_hall_repo_impl.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Register Dio instance
  getIt.registerSingleton<Dio>(DioFactory.dio);
  // Register API Service with the Dio instance
  getIt.registerSingleton<ApiService>(ApiService(getIt.get<Dio>()));
  // Register application-wide repo
  getIt.registerLazySingleton<AppRepo>(
    () => AppRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  // Register application-wide cubit
  getIt.registerFactory<AppCubit>(
    () => AppCubit(
      getIt.get<AppRepo>(),
    ),
  );
  getIt.registerFactory<AcademyContactCubit>(
    () => AcademyContactCubit(
      getIt.get<AppRepo>(),
    ),
  );
  // <---------------------------------------------------------------------------->
  // Features
  // Auth
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  // Auth Cubit
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(
      getIt.get<AuthRepo>(),
    ),
  );
  // <---------------------------------------------------------------------------->
  // Home
  getIt.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  // Home Cubits
  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(),
  );
  getIt.registerFactory<CountStatisticsCubit>(
    () => CountStatisticsCubit(
      getIt.get<HomeRepo>(),
    ),
  );
  getIt.registerFactory<CategoriesCubit>(
    () => CategoriesCubit(
      getIt.get<HomeRepo>(),
    ),
  );
  getIt.registerFactory<AcademyVideosCubit>(
    () => AcademyVideosCubit(
      getIt.get<HomeRepo>(),
    ),
  );
  getIt.registerFactory<ReviewsCubit>(
    () => ReviewsCubit(
      getIt.get<HomeRepo>(),
    ),
  );
  // <---------------------------------------------------------------------------->
  // Category Terms
  getIt.registerLazySingleton<CategoryTermRepo>(
    () => CategoryTermRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  // Category Terms Cubit
  getIt.registerFactory<CategoryTermCubit>(
    () => CategoryTermCubit(
      getIt.get<CategoryTermRepo>(),
    ),
  );
  // Check Course Enrollment
  getIt.registerFactory<CheckEnrollmentCubit>(
    () => CheckEnrollmentCubit(
      getIt.get<CategoryTermRepo>(),
    ),
  );
  // <---------------------------------------------------------------------------->
  // Study Hall
  getIt.registerLazySingleton<StudyHallRepo>(
    () => StudyHallRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  // Study Hall Cubits
  getIt.registerFactory<StudyHallCubit>(
    () => StudyHallCubit(
      getIt.get<StudyHallRepo>(),
    ),
  );
  // <---------------------------------------------------------------------------->
  // Courses
  getIt.registerLazySingleton<CoursesRepo>(
    () => CoursesRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  // Courses Cubit
  getIt.registerFactory<CoursesCubit>(
    () => CoursesCubit(
      getIt.get<CoursesRepo>(),
    ),
  );
  getIt.registerFactory<UserCategoryCubit>(
    () => UserCategoryCubit(
      getIt.get<CoursesRepo>(),
    ),
  );
  getIt.registerFactory<CoursesLayoutCubit>(
    () => CoursesLayoutCubit(),
  );
  // <---------------------------------------------------------------------------->
  // About
  getIt.registerFactory<AboutRepo>(
    () => AboutRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  // About Cubits
  getIt.registerFactory<AboutAcademyCubit>(
    () => AboutAcademyCubit(
      getIt.get<AboutRepo>(),
    ),
  );
  getIt.registerFactory<PartnersCubit>(
    () => PartnersCubit(
      getIt.get<AboutRepo>(),
    ),
  );
  getIt.registerFactory<AcademyBranchCubit>(
    () => AcademyBranchCubit(
      getIt.get<AboutRepo>(),
    ),
  );
  // <---------------------------------------------------------------------------->
  // Quiz
  getIt.registerLazySingleton<QuizRepo>(
    () => QuizRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  // Quiz Cubit
  getIt.registerFactoryParam<QuizCubit, QuizModel, StudyHallCubit>(
    (quiz, studyHallCubit) => QuizCubit(
      quiz,
      getIt.get<QuizRepo>(),
      studyHallCubit,
    ),
  );
  // <---------------------------------------------------------------------------->
  // MyCourses
  getIt.registerLazySingleton<MyCoursesRepo>(
    () => MyCoursesRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  getIt.registerFactory<MyCoursesCubit>(
    () => MyCoursesCubit(
      getIt.get<MyCoursesRepo>(),
    ),
  );
  getIt.registerFactory<MyCoursesLayoutCubit>(
    () => MyCoursesLayoutCubit(),
  );
  // <---------------------------------------------------------------------------->
  // Profile
  getIt.registerLazySingleton<ProfileRepo>(
    () => ProfileRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(
      getIt.get<ProfileRepo>(),
    ),
  );
  getIt.registerFactory<NotificationsCubit>(
    () => NotificationsCubit(
      getIt.get<ProfileRepo>(),
    ),
  );
  getIt.registerFactory<LectureScheduleCubit>(
    () => LectureScheduleCubit(
      getIt.get<ProfileRepo>(),
    ),
  );
  getIt.registerFactory<ExamScheduleCubit>(
    () => ExamScheduleCubit(
      getIt.get<ProfileRepo>(),
    ),
  );
  // <---------------------------------------------------------------------------->
  // Requests
  getIt.registerLazySingleton<RequestsRepo>(
    () => RequestsRepoImpl(
      apiService: getIt<ApiService>(),
    ),
  );
  // Requests Cubit
  getIt.registerFactory<RequestsCubit>(
    () => RequestsCubit(
      getIt.get<RequestsRepo>(),
    ),
  );
  // Previous Requests Cubit
  getIt.registerFactory<PreviousRequestsCubit>(
    () => PreviousRequestsCubit(
      getIt.get<RequestsRepo>(),
    ),
  );
  // Download Cubit
  getIt.registerFactory<DownloadCubit>(
    () => DownloadCubit(
      getIt.get<RequestsRepo>(),
    ),
  );
  // <---------------------------------------------------------------------------->
  // Chat
  getIt.registerLazySingleton<ChatRepo>(
    () => ChatRepoImpl(
      apiService: getIt.get<ApiService>(),
    ),
  );
  // Chat Cubit
  getIt.registerFactory<ChatCubit>(
    () => ChatCubit(
      getIt.get<ChatRepo>(),
    ),
  );
  // <---------------------------------------------------------------------------->
  // Academy Images
  getIt.registerLazySingleton<AcademyImagesRepo>(
    () => AcademyImagesRepoImpl(),
  );
  // Academy Images Cubit
  getIt.registerFactory<AcademyImagesCubit>(
    () => AcademyImagesCubit(
      getIt.get<AcademyImagesRepo>(),
    ),
  );
  // <---------------------------------------------------------------------------->
  // Store
  getIt.registerLazySingleton<StoreRepo>(
    () => StoreRepoImpl(
      apiService: getIt.get<ApiService>(),
    ),
  );
  // Filter Cubit
  getIt.registerFactory<FilterLayoutCubit>(
    () => FilterLayoutCubit(),
  );
  // Store Product Cubit
  getIt.registerFactory<StoreProductCubit>(
    () => StoreProductCubit(
      getIt.get<StoreRepo>(),
    ),
  );
  // Store Offers
  getIt.registerFactory<OffersCubit>(
    () => OffersCubit(
      getIt.get<StoreRepo>(),
    ),
  );
  // Store Categories
  getIt.registerFactory<StoreCategoriesCubit>(
    () => StoreCategoriesCubit(
      getIt.get<StoreRepo>(),
    ),
  );
  // Store Best Offers
  getIt.registerFactory<BestOffersCubit>(
    () => BestOffersCubit(
      getIt.get<StoreRepo>(),
    ),
  );
  // Store Best Offers
  getIt.registerFactory<SchoolSuppliesCubit>(
    () => SchoolSuppliesCubit(
      getIt.get<StoreRepo>(),
    ),
  );
  // Filters
  getIt.registerFactory<FiltersCubit>(
    () => FiltersCubit(
      getIt.get<StoreRepo>(),
    ),
  );
  // Recent Courses
  getIt.registerFactory<RecentCoursesCubit>(
    () => RecentCoursesCubit(
      getIt.get<StoreRepo>(),
    ),
  );
  // Cart
  getIt.registerFactory<CartCubit>(
    () => CartCubit(
      getIt.get<StoreRepo>(),
    ),
  );
  // Filter Results Cubit
  getIt.registerFactory<FilterResultCubit>(
    () => FilterResultCubit(
      getIt.get<StoreRepo>(),
    ),
  );
}
