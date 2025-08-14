import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  int filterIndex = 0;
  void updateFilterIndex(int index){
    filterIndex = index;
    emit(FilterIndexUpdated());
  }
}
