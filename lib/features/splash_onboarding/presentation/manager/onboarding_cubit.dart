import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/routing/routes.dart';

class OnboardingCubit extends Cubit<int> {
  final int length;

  /// Controllers for the three carousels.
  final PageController backgroundController;
  final CarouselSliderController imageController;
  final CarouselSliderController textController;
  final Duration duration = const Duration(milliseconds: 500);

  OnboardingCubit({required this.length})
      : backgroundController = PageController(),
        imageController = CarouselSliderController(),
        textController = CarouselSliderController(),
        super(0);

  void goToPage(int index) {
    if (index >= 0 && index < length) {
      emit(index);
      backgroundController.animateToPage(
        index,
        duration: duration,
        curve: Curves.easeInOut,
      );
      imageController.animateToPage(
        index,
        duration: duration,
        curve: Curves.easeInOut,
      );
      textController.animateToPage(
        index,
        duration: duration,
        curve: Curves.easeInOut,
      );
    }
  }

  void nextPage() {
    if (state < length - 1) {
      goToPage(state + 1);
    }
  }

  void previousPage() {
    if (state > 0) {
      goToPage(state - 1);
    }
  }

  void goToLogin(BuildContext context) {
    context.pushNamed(Routes.login);
  }

  @override
  Future<void> close() {
    backgroundController.dispose();
    return super.close();
  }
}
