import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'layout_state.dart';

class CoursesLayoutCubit extends Cubit<CoursesLayoutState> {
  CoursesLayoutCubit() : super(LayoutInitial());
  bool isGrid = true;

  void toggleLayout(bool value) {
    isGrid = value;
    emit(LayoutUpdated());
  }
}
