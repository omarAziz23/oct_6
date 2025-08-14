import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/profile/data/models/change_password/change_password_request.dart';
import 'package:october_6/features/profile/data/models/favorite_course_model.dart';
import 'package:october_6/features/profile/data/models/profile_model.dart';
import 'package:october_6/features/profile/data/models/result_model/result_request.dart';
import 'package:october_6/features/profile/data/models/result_model/result_response.dart';
import 'package:october_6/features/profile/data/repo/profile_repo.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this.profileRepo) : super(ProfileInitial()) {
    currentPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
    confirmNewPasswordController = TextEditingController();
    formKey = GlobalKey<FormState>();
  }

  final ProfileRepo profileRepo;

  int selectedQuestionTab = 0;
  late final TextEditingController currentPasswordController;
  late final TextEditingController newPasswordController;
  late final TextEditingController confirmNewPasswordController;
  late final GlobalKey<FormState> formKey;

  void changeQuestionTab(int index) {
    selectedQuestionTab = index;
    emit(UpdateQuestionsTab());
  }

  Future<void> getResults({required ResultRequest request}) async {
    emit(ResultLoading());
    final result = await profileRepo.getResults(request: request);
    result.fold(
      (failure) {
        emit(ResultFailure(errorMessage: failure.errorMessage));
      },
      (results) {
        emit(ResultSuccess(results: results));
      },
    );
  }

  Future<void> changePassword() async {
    emit(ChangePasswordLoading());
    final result = await profileRepo.changePassword(
      request: ChangePasswordRequest(
        currentPassword: currentPasswordController.text.trim(),
        newPassword: newPasswordController.text.trim(),
        rePassword: confirmNewPasswordController.text.trim(),
      ),
    );
    result.fold(
      (failure) {
        emit(ChangePasswordFailure(errorMessage: failure.errorMessage));
      },
      (_) {
        emit(ChangePasswordSuccess());
      },
    );
  }

  Future<void> getProfile() async {
    emit(ProfileLoading());
    final result = await profileRepo.getProfile();
    result.fold(
      (failure) {
        emit(ProfileFailure(errorMessage: failure.errorMessage));
      },
      (profile) {
        emit(ProfileSuccess(userProfile: profile));
      },
    );
  }

  Future<void> getFavoriteCourses() async {
    emit(FavoriteCoursesLoading());
    final result = await profileRepo.getFavorites();
    result.fold(
      (failure) {
        emit(FavoriteCoursesFailure(errorMessage: failure.errorMessage));
      },
      (favoriteCourses) {
        emit(FavoriteCoursesSuccess(favoriteCourses: favoriteCourses));
      },
    );
  }

  @override
  Future<void> close() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmNewPasswordController.dispose();
    return super.close();
  }
}
