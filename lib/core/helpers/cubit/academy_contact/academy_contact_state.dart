part of 'academy_contact_cubit.dart';

@immutable
sealed class AcademyContactState {}

final class AcademyContactInitial extends AcademyContactState {}

final class AcademyContactsLoading extends AcademyContactState {}

final class AcademyContactsSuccess extends AcademyContactState {
  final AcademyContact academyContact;

  AcademyContactsSuccess({required this.academyContact});
}

final class AcademyContactsFailure extends AcademyContactState {
  final String errorMessage;

  AcademyContactsFailure({required this.errorMessage});
}
