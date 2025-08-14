class ApiEndpoints {
  static const String baseUrl = 'https://elearningapi.trscorg.com';
  static const String registerBaseUrl = 'https://6oaerp.6ohd.com/api/erp';
  static const String login = '/api/ClientLanding/login';
  static const String getCountStatistics = '/api/ClientLanding/GetCountStatistics';
  static const String getCategoriesByType = '/api/ClientLanding/GetCategoriesByType';
  static const String getSemester = '/api/ClientLanding/GetSemesters';
  static const String getReviewsList = '/api/ClientLanding/GetReviewsList';
  static const String registerCourseReview = '/api/ClientLanding/RegisterCourseReview';
  static const String getPartners = '/api/ClientLanding/GetPartners';
  static const String getAcademyVideos = '/api/ClientLanding/GetAcademyVideos';
  static const String getAcademyBranches = '/api/ClientLanding/GetAcademyBranches';
  static const String getAcademyContacts = '/api/ClientLanding/GetAcademyContacts';
  static const String getCoursesByCategorySemesterId = '/api/ClientLanding/GetCoursesByCategorySemesterId';
  static const String uploadTaskAnswer = '/api/ClientLanding/UploadTaskAnswer';
  static const String registerCourseQuestion = '/api/ClientLanding/RegisterCourseQuestion';
  static const String getCourseContent = '/api/ClientLanding/GetCourseContent';
  static const String getQuizById = '/api/ClientLanding/GetQuizById';
  static const String submitQuiz = '/api/ClientLanding/SubmitQuize';
  static const String getDropDownData = '/institutionsManagement/institution-collection';
  static const String registerNewClient = '/callcenters/register_new_client';
  static const String getLectureNotificationCount = '/api/ClientLanding/GetNotificationCount';
  static const String getLectureNotifications = '/api/ClientLanding/GetNotifications';
  static const String getLectureSchedule = '/api/ClientLanding/GetLectureSchedule';
  static const String getLectureScheduleTable = '/study-examination-system/get-student-lecture-table';
  static const String getExamSchedule = '/api/ClientLanding/GetExamSchedule';
  static const String getExamScheduleTable = '/study-examination-system/get-student-exam-table';
  static const String getResult = '/study-examination-system/get-student-result';
  static const String changePassword = '/api/ClientLanding/ChangePassword';
  static const String getProfile = '/api/ClientLanding/GetProfile';
  static const String getNotificationsCount = '/students-notifications/get-notifications-count';
  static const String getNotifications = '/students-notifications/get-notifications';
  static const String changeNotificationStatus = '/students-notifications/change-status-notification';
  static const String updateIsFavorite = '/api/ClientLanding/UpdateIsFavorite';
  static const String getEnrollCourses = '/api/ClientLanding/GetEnrollCourses';
  static const String getFavoriteCourses = '/api/ClientLanding/GetFavouriteCourses';
  static const String getReasons = '/students-management-system/students-requests/get-reasons';
  static const String getStudentInformation = '/students-management-system/students/get-student-information';
  static const String createStudentRequest = '/students-management-system/students-requests/create-request';
  static const String getSections = '/institutionsManagement/get_sections';
  static const String getBranches = '/institutionsManagement/get_branches';
  static const String getUnionCards = '/students-management-system/students-requests/get-union-cards';
  static const String getPaymentSystem = '/accounting-system/payment-systems/get-payment-systems';
  static const String getRequestCategory = '/students-management-system/students-requests/get-requests-categories';
  static const String getChannels = '/messages-system/messages-channels/get-channels';
  static const String getMessages = '/messages-system/get-student-messages';
  static const String addStudentMessage = '/messages-system/add-student-message';
  static const String getOffers = '/api/LandingStore/GetOffers';
  static const String getStoreCategories = '/api/LandingStore/GetCategories';
  static const String getStoreBestOffers = '/api/LandingStore/GetBestOffers';
  static const String getStoreProducts = '/api/LandingStore/GetProducts';
  static const String getStoreFilters = '/api/LandingStore/GetFilters';
  static const String getRecentCourses = '/api/LandingStore/GetRecentCourses';
  static const String getPayMethods = '/api/LandingStore/GetPayMethods';
  static const String getFilterCourses = '/api/LandingStore/GetFilterCourses';
  static const String registerStoreOrder = '/api/LandingStore/RegisterOrder';
  static const String getClientPendingPayments = '/api/ClientLanding/GetClientPendingPayments';
  static const String getOnlineEnrollCourses = '/api/ClientLanding/GetOnlineEnrollCourses';

  static String getCategoryForGuest({required String id}) {
    return '/api/ClientLanding/GetCategoryForGuest/$id';
  }

  static String getStoreCourse({required String id}) {
    return '/api/LandingStore/GetCourseById/$id';
  }

  static String checkCourseEnroll({required String id}) {
    return '/api/ClientLanding/CheckCourseEnroll/$id';
  }

  static String getCategoryForUser({required String id}) {
    return '/api/ClientLanding/GetCategoryForUser/$id';
  }

  static String getCourseById({required String id}) {
    return '/api/ClientLanding/GetCourseById/$id';
  }

  static String updateLectureNotification({required String id}) {
    return '/api/ClientLanding/updateIsRead/$id';
  }

  static String getAcademyImages({required String imageType}) {
    return '/api/ClientLanding/GetAcademyImages/$imageType';
  }

  static String getQuestionAnswer({required String questionId}) {
    return '/api/ClientLanding/GetCourseQuestionAnswer/$questionId';
  }

  static String getStudentRequests({required String page}) {
    return '/students-management-system/students-requests/get-student-requests?page=$page';
  }

  static String getZoomMeetingInfo({required String meetingId}) {
    return '/api/ClientLanding/GetZoomMeetingInfo/$meetingId';
  }
}
