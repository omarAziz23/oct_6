part of 'academy_branch_cubit.dart';

@immutable
sealed class AcademyBranchState {}

final class AcademyBranchInitial extends AcademyBranchState {}
final class AcademyBranchLoading extends AcademyBranchState {}
final class AcademyBranchSuccess extends AcademyBranchState {
  final List<AcademyBranchModel> academyBranches;
  AcademyBranchSuccess({required this.academyBranches});
}
final class AcademyBranchFailure extends AcademyBranchState {
  final String errorMessage;
  AcademyBranchFailure({required this.errorMessage});
}
