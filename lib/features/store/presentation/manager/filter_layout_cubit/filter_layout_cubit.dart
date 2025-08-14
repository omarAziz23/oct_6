import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'filter_layout_state.dart';

class FilterLayoutCubit extends Cubit<FilterLayoutState> {
  FilterLayoutCubit() : super(FilterLayoutInitial());
  bool isGrid = true;

  void toggleLayout(bool value) {
    isGrid = value;
    emit(LayoutUpdated());
  }
}
