import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/models/arguments_models/academy_images_view_args.dart';
import 'package:october_6/core/models/arguments_models/category_courses_args.dart';
import 'package:october_6/core/models/arguments_models/chat_room_args.dart';
import 'package:october_6/core/models/arguments_models/filter_args.dart';
import 'package:october_6/core/models/arguments_models/filter_result_args.dart';
import 'package:october_6/core/models/arguments_models/quiz_args_model.dart';
import 'package:october_6/core/models/arguments_models/request_model.dart';
import 'package:october_6/core/models/arguments_models/store_product_details_args.dart';
import 'package:october_6/core/models/arguments_models/study_hall_args.dart';
import 'package:october_6/core/models/arguments_models/success_model.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_bottom_nav_bar/app_bottom_navigation_bar.dart';
import 'package:october_6/features/about/presentation/views/photo_gallery/photo_gallery_grid_view.dart';
import 'package:october_6/features/academy_images/presentation/views/academy_images_view.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/category_courses_view.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/category_term_details_view.dart';
import 'package:october_6/features/chat/presentation/views/chat_full_image_view.dart';
import 'package:october_6/features/chat/presentation/views/chat_history.dart';
import 'package:october_6/features/chat/presentation/views/chat_room.dart';
import 'package:october_6/features/courses/presentation/views/semester_view.dart';
import 'package:october_6/features/courses/presentation/views/trailer_video_player_view.dart';
import 'package:october_6/features/home/presentation/views/all_reviews/all_reviews_view.dart';
import 'package:october_6/features/home/presentation/views/all_videos/all_videos_view.dart';
import 'package:october_6/features/home/presentation/views/categories/categories_view.dart';
import 'package:october_6/features/login/presentation/views/login_view.dart';
import 'package:october_6/features/my_courses/presentation/manager/my_courses_layout/my_courses_layout_cubit.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/after_splash_view.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/onboarding_view.dart';
import 'package:october_6/features/request/presentation/views/create_request_view.dart';
import 'package:october_6/features/request/presentation/views/previous_requests_view.dart';
import 'package:october_6/features/request/presentation/views/request_view.dart';
import 'package:october_6/features/profile/presentation/views/change_password/change_password_view.dart';
import 'package:october_6/features/profile/presentation/views/exams_schedule/exams_schedule_view.dart';
import 'package:october_6/features/profile/presentation/views/favorite/favorite_view.dart';
import 'package:october_6/features/profile/presentation/views/lecture_schedule/lecture_schedule_view.dart';
import 'package:october_6/features/profile/presentation/views/notifications/notifications_view.dart';
import 'package:october_6/features/profile/presentation/views/personal_profile/personal_profile.dart';
import 'package:october_6/features/profile/presentation/views/profile_questions/profile_question.dart';
import 'package:october_6/features/profile/presentation/views/result/result_view.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/quiz/views/quiz_answers_view.dart';
import 'package:october_6/features/quiz/views/quiz_completed_view.dart';
import 'package:october_6/features/quiz/views/quiz_questions_view.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/splash_view.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/cart_view.dart';
import 'package:october_6/features/store/presentation/views/cart/payment_view.dart';
import 'package:october_6/features/store/presentation/views/filter/filter_view.dart';
import 'package:october_6/features/store/presentation/views/filter_results/filter_results_view.dart';
import 'package:october_6/features/store/presentation/views/store/show_all_best_offers_view.dart';
import 'package:october_6/features/store/presentation/views/store/show_all_study_supplies.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/store_product_details_view.dart';
import 'package:october_6/features/study_hall/data/models/zoom_meeting_info.dart';
import 'package:october_6/features/study_hall/presentation/views/study_hall_view.dart';
import 'package:october_6/features/study_hall/presentation/views/success_view.dart';
import 'package:october_6/features/study_hall/presentation/views/zoom_meeting_view.dart';

class AppRouter {
  Route<dynamic>? generateRouter(RouteSettings settings) {
    final Object? arguments = settings.arguments;
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const SplashView(),
        );
      case Routes.afterSplash:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const AfterSplashView(),
        );
      case Routes.onboarding:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const OnboardingView(),
        );
      case Routes.login:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const LoginView(),
        );
      case Routes.navigationBar:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => BlocProvider(
            create: (context) => getIt.get<MyCoursesLayoutCubit>(),
            child: const AppBottomNavigationBar(),
          ),
        );
      case Routes.categories:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => CategoriesView(
            category: arguments as CourseCategoryModel,
          ),
        );
      case Routes.academyImagesViewer:
        final args = settings.arguments as AcademyImagesViewArgs;
        return MaterialPageRoute(
          settings: settings,
          builder: (context) {
            return AcademyImagesView(
              appBarTitle: args.title,
              images: args.images,
              selectedIndex: args.selectedIndex,
            );
          },
        );
      case Routes.allVideos:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const AllVideosView(),
        );
      case Routes.photoGalleryGrid:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const PhotoGalleryGridView(),
        );
      case Routes.allReviews:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const AllReviewsView(),
        );
      case Routes.profileQuestions:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => ProfileQuestions(title: arguments as String),
        );
      case Routes.categoryTerms:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) {
            return CategoryCoursesView(
              categoryCoursesArgs: arguments as CategoryCoursesArgs,
            );
          },
        );
      case Routes.categoryTermsDetails:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) {
            return CategoryTermDetailsView(
              courseId: arguments as String,
            );
          },
        );
      case Routes.studyHall:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) {
            return StudyHallView(
              args: arguments as StudyHallArgs,
            );
          },
        );
      case Routes.quizQuestions:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => QuizQuestionsView(
            quiz: (arguments as QuizArgsModel).quiz,
            studyHallCubit: arguments.studyHallCubit,
          ),
        );
      case Routes.quizCompleted:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => QuizCompletedView(
            quizCubit: arguments as QuizCubit,
          ),
        );
      case Routes.quizAnswers:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => QuizAnswersView(
            quizCubit: arguments as QuizCubit,
          ),
        );
      case Routes.notifications:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const NotificationsView(),
        );
      case Routes.lectureSchedule:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const LectureScheduleView(),
        );
      case Routes.examsSchedule:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const ExamsScheduleView(),
        );
      case Routes.result:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const ResultView(),
        );
      case Routes.semesters:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => SemesterView(
            category: arguments as CourseCategoryModel,
          ),
        );
      case Routes.successView:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => SuccessView(
            successModel: arguments as SuccessModel,
          ),
        );
      case Routes.trailerVideoPlayer:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => TrailerVideoPlayerView(
            videoUrl: arguments as String,
          ),
        );
      case Routes.changePassword:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const ChangePasswordView(),
        );
      case Routes.personalProfile:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const PersonalProfile(),
        );
      case Routes.favoriteView:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const FavoriteView(),
        );
      case Routes.createRequest:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const CreateRequestView(),
        );
      case Routes.request:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => RequestView(
            requestArgs: arguments as RequestArgsModel,
          ),
        );
      case Routes.previousRequests:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const PreviousRequestsView(),
        );
      case Routes.chatHistory:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => const ChatHistory(),
        );
      case Routes.chatRoom:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => ChatRoom(
            chatRoomArgs: arguments as ChatRoomArgs,
          ),
        );
      case Routes.zoomMeeting:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => ZoomMeetingView(
            meetingInfo: arguments as ZoomMeetingInfo,
          ),
        );
      case Routes.filter:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => FilterView(
            args: arguments as FilterArgs,
          ),
        );
      case Routes.filterResults:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => FilterResultsView(
            filterResultArgs: arguments as FilterResultArgs,
          ),
        );
      case Routes.storeProductDetails:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => StoreProductDetailsView(
            storeProductDetailsArgs: arguments as StoreProductDetailsArgs,
          ),
        );
      case Routes.cart:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => CartView(
            cartCubit: arguments as CartCubit?,
          ),
        );
      case Routes.payment:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => PaymentView(
            cartCubit: arguments as CartCubit?,
          ),
        );
      case Routes.showAllBestOffers:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => ShowAllBestOffersView(
            cartCubit: arguments as CartCubit,
          ),
        );
      case Routes.showAllStudySupplies:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => ShowAllStudySupplies(
            cartCubit: arguments as CartCubit,
          ),
        );
      case Routes.showChatFullImage:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => ChatFullImageView(
            imageUrl: arguments as String,
          ),
        );

      default:
        return null;
    }
  }
}
