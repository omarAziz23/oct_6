import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/about/data/models/academy_branch.dart';
import 'package:october_6/features/about/data/repo/about_repo.dart';

part 'academy_branch_state.dart';

class AcademyBranchCubit extends Cubit<AcademyBranchState> {
  AcademyBranchCubit(this.aboutRepo) : super(AcademyBranchInitial());
  final AboutRepo aboutRepo;

  Future<void> getAcademyBranch() async {
    emit(AcademyBranchLoading());
    final result = await aboutRepo.getAcademyBranch();
    if(isClosed) return;
    result.fold(
      (failure) {
        if(isClosed) return;
        emit(AcademyBranchFailure(errorMessage: failure.errorMessage));
      },
      (academyBranches) {
        if(isClosed) return;
        emit(AcademyBranchSuccess(academyBranches: academyBranches));
      },
    );
  }
}
