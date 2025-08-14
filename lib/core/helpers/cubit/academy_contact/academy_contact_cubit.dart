import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/models/app_models/academy_contacts.dart';
import 'package:october_6/core/models/app_repo/app_repo.dart';

part 'academy_contact_state.dart';

class AcademyContactCubit extends Cubit<AcademyContactState> {
  AcademyContactCubit(this.appRepo) : super(AcademyContactInitial());
  final AppRepo appRepo;
  AcademyContact? academyContact;

  Future<void> getAcademyContacts() async {
    emit(AcademyContactsLoading());
    final result = await appRepo.getAcademyContacts();
    result.fold(
      (failure) => emit(
        AcademyContactsFailure(errorMessage: failure.errorMessage),
      ),
      (contacts) {
        academyContact = contacts;
        emit(AcademyContactsSuccess(academyContact: contacts));
      },
    );
  }
}
