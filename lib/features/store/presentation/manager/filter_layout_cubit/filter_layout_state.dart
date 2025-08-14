part of 'filter_layout_cubit.dart';

@immutable
sealed class FilterLayoutState {}

final class FilterLayoutInitial extends FilterLayoutState {}

final class LayoutUpdated extends FilterLayoutState {}
