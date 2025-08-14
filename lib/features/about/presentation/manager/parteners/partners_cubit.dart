import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/about/data/models/partner_model.dart';
import 'package:october_6/features/about/data/repo/about_repo.dart';

part 'partners_state.dart';

class PartnersCubit extends Cubit<PartnersState> {
  PartnersCubit(this.aboutRepo) : super(PartnersInitial());
  final AboutRepo aboutRepo;

  Future<void> getPartners() async {
    emit(PartnersLoading());
    final result = await aboutRepo.getPartners();
    if(isClosed) return;
    result.fold(
      (failure) {
        if(isClosed) return;
        emit(PartnersFailure(errorMessage: failure.errorMessage));
      },
      (partners) {
        if(isClosed) return;
        emit(PartnersSuccess(partners: partners));
      },
    );
  }
}
