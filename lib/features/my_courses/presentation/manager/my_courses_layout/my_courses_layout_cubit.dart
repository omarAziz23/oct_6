import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'my_courses_layout_state.dart';

class MyCoursesLayoutCubit extends Cubit<MyCoursesLayoutState> {
  MyCoursesLayoutCubit() : super(MyCoursesLayoutInitial());
  bool isGrid = true;
  int selectedTab = 0;

  void toggleLayout(bool value) {
    isGrid = value;
    emit(LayoutUpdated());
  }

  void updateTab(int index) {
    if (index != selectedTab) {
      selectedTab = index;
      emit(SelectedTabUpdated());
    }
  }

  void reset() {
    isGrid = true;
    selectedTab = 0;
  }
}
