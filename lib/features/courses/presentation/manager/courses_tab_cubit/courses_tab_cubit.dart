import 'package:flutter_bloc/flutter_bloc.dart';

class CoursesTabCubit extends Cubit<int> {
  CoursesTabCubit() : super(0);

  void updateTab(int index) {
    if (index != state) {
      emit(index);
    }
  }
}
